# docs/common.md and docs/writing-generate-ast.md define the declarations and
# helpers in this file.
# The grammar keeps most of a Batch line as text: a command's arguments, the
# value of a `set` and the sum of a `set /a`, with the variables inside them.
# cmd.exe reads that text, and ignores the case of keywords, commands and
# variable names. So this stage reads the text the way cmd.exe does, into
# words, values and the variables they use, so that the engine can rename
# the variables and labels that a solution defines.
module Rosetta::Languages::Batch::Common
  class GenerateAST < Rosetta::Engine::GenerateAST
    # A variable that a value or a command uses, as cmd.exe expands it:
    # `%~1` and `%*` (an argument), `%%i` or `%%~ni` (a loop's variable),
    # `%name%` or `%name:~1,2%` (expanded when cmd.exe reads the line) and
    # `!name!` or `!name:a=b!` (expanded when the line runs).
    REFERENCE = /
      %%(?<loop_modifier>~[a-z$:]*)?(?<loop>[a-z0-9])
      | (?<argument>%~[a-z$:]*[0-9]|%[0-9*])
      | %(?<percent>[^%:\s]+)(?<percent_modifier>:[^%\n]*)?%
      | !(?<delayed>[^!:\s]+)(?<delayed_modifier>:[^!\n]*)?!
    /xi

    # A variable's name, or a piece of one, such as `sieve` in `sieve[%i%]`.
    NAME = /[a-z_$#@][\w$#@.-]*/i

    # The operators of `set /a`, longest first.
    OPERATORS = ["<<=", ">>=", "+=", "-=", "*=", "/=", "%=", "&=", "|=", "^=", "<<", ">>", "=", "+", "-", "*",
                 "/", "%", "&", "|", "^", "!", "~", "(", ")", ","].freeze

    JOINS = { "&&" => :and, "||" => :or, "&" => :then, "|" => :pipe }.freeze

    STATEMENTS = ["echo_off", "variable_assignment", "if_stmt", "goto_stmt", "call_stmt", "exit_stmt",
                  "setlocal_stmt", "endlocal_stmt", "for_stmt", "redirect_stmt", "pipe_stmt", "cond_exec",
                  "command_sep", "parenthesized", "macro_invocation", "cmd", "label"].freeze

    def call
      tree.tap do
        find_the_variables_of_loops!
        mark_the_commands_that_are_not_printed!
        write_echo_off_as_one_word!
        write_labels_jumps_and_exits_as_names!
        write_setlocal_with_its_options_in_order!
        write_assignments_as_names_and_values!
        write_commands_as_words!
        write_redirections_as_words!
        write_conditions_as_tests!
        write_loops_as_variables_and_items!
        write_joined_commands_by_their_operator!
        write_every_body_as_a_block!
      end
    end

    private
    # Find the letters of the loops' variables. cmd.exe reads `%%i` as the
    # variable of a loop only if a loop uses `i`, and as `%i` otherwise, so
    # `set /a x=y%%2` takes the remainder.
    def find_the_variables_of_loops!
      @loop_letters = Set.new
      each_node(tree) do |node, _|
        @loop_letters << node.text[-1] if node.type == "for_variable"
      end
    end

    # Mark each command that starts with `@`, because cmd.exe doesn't print
    # it before it runs, even when `echo` is on.
    # @echo Hello  ->  (quiet (cmd ...))
    def mark_the_commands_that_are_not_printed!
      transform(tree, "[#{STATEMENTS.map { |type| "(#{type})" }.join(' ')}] @node") do |match|
        node = match.node
        next nil unless node.children.first&.type == "@"

        node.children = node.children.drop(1)
        build(:quiet, node)
      end
    end

    # echo off  ->  (echo off)
    def write_echo_off_as_one_word!
      transform(tree, "(echo_off) @node") do |match|
        words = text_of(match.node).downcase
        build(:echo, token(words.include?("off") ? "off" : "on"))
      end
    end

    # Write each label as its name, in lower case, because cmd.exe ignores
    # the case of labels. `goto :eof` and `exit /b` leave the script or the
    # call.
    # :Main  ->  (label main)
    # GOTO :Main  ->  (goto main)
    # call :Count %1  ->  (call count (argument %1))
    # exit /B 0  ->  (exit /b 0)
    def write_labels_jumps_and_exits_as_names!
      transform(tree, "[(label) (goto_stmt) (call_stmt) (exit_stmt)] @node") do |match|
        node = match.node
        case node.type
        when "label" then build(:label, label_name(node.text[/\A:\s*(\S+)/, 1], field: "name"))
        when "goto_stmt" then goto_node(node)
        when "call_stmt" then call_node(node)
        else exit_node(node)
        end
      end
    end

    def goto_node(node)
      target = text_of(node).strip.sub(/\A@?\s*goto\s*/i, "").sub(/\s+.*\z/m, "")
      return build(:goto, token(":eof")) if target.casecmp?(":eof")

      build(:goto, *jump_target(target.delete_prefix(":")))
    end

    def call_node(node)
      text = text_of(node).strip.sub(/\A@?\s*call\b\s*/i, "")
      if text.start_with?(":")
        target, rest = text.delete_prefix(":").split(/\s+/, 2)
        return build(:call, *jump_target(target), *arguments(rest.to_s))
      end

      build(:call, command_node(text))
    end

    def exit_node(node)
      words = text_of(node).strip.downcase.delete_suffix(";").split(/\s+/).drop(1)
      build(:exit, *words.flat_map { |word| word.start_with?("/") ? [token(word)] : pieces(word) })
    end

    # A jump's target is a label, unless a variable picks it.
    # goto %choice%  ->  (goto (expand choice))
    def jump_target(text)
      return [label_name(text)] if text.match?(/\A#{NAME}\z/o) || text.match?(/\A[^%!\s]+\z/)

      pieces(text)
    end

    def label_name(text, field: nil) = leaf(:label_name, text.downcase, field:)

    # Sort the options of `setlocal`, because their order makes no
    # difference.
    # SETLOCAL EnableExtensions EnableDelayedExpansion  ->  (setlocal enabledelayedexpansion enableextensions)
    def write_setlocal_with_its_options_in_order!
      transform(tree, "[(setlocal_stmt) (endlocal_stmt)] @node") do |match|
        words = text_of(match.node).downcase.split(/\s+/).reject(&:empty?).map { |word| word.delete_prefix("@") }
        build(words.first.to_sym, *words.drop(1).sort.map { |word| token(word) })
      end
    end

    # Write each `set` as the name it sets and the value it gives. cmd.exe
    # reads `set "x=1"` and `set x=1` as the same, if nothing follows the
    # value. A `set /a` becomes its sum, with each variable it sets.
    # set "Name=%~1"  ->  (set (target name) (value %~1))
    # set /a count+=1  ->  (set_arithmetic (target count) += 1)
    # set /p year=Year:  ->  (set_prompt (target year) (value "Year:"))
    def write_assignments_as_names_and_values!
      transform(tree, "(variable_assignment) @node") do |match|
        node = match.node
        arithmetic = node.children.find { |child| child.type == "arithmetic_assignment" }
        next build(:set_arithmetic, *arithmetic_items(arithmetic_text(arithmetic))) if arithmetic

        prompt = node.children.find { |child| child.type == "prompt_assignment" }
        next build(:set_prompt, *name_and_value(prompt.children)) if prompt

        build(:set, *name_and_value(node.children))
      end
    end

    def arithmetic_text(node)
      text = node.children.find { |child| child.type == "arithmetic_expression" }.text
      text.delete('"').gsub(/\^(.)/, '\1')
    end

    def name_and_value(children)
      equals = children.index { |child| child.type == "=" }
      name_children = children[0...(equals || children.size)].select do |child|
        ["variable_name", "variable_reference"].include?(child.type)
      end
      name = build(:target, *name_parts(name_children.map(&:text).join, field: "name"))
      return [name] unless equals

      value = children[(equals + 1)..].find { |child| child.type.end_with?("assignment_value") }
      extra = children[(equals + 1)..].find { |child| child.type == "argument_list" }
      [name, build(:value, *pieces(value ? value.text : "")), *(extra ? [build(:after, *arguments(extra.text))] : [])]
    end

    # Write each command as its name, in lower case, and its arguments, as
    # cmd.exe splits them. `echo` writes its text as it is, spaces and all.
    # ECHO One for %name%, one for me.  ->  (command echo (text "One for " (expand name) ", one for me."))
    # FINDSTR /R "^[0-9]*$" x.txt  ->  (command findstr /r (argument "\"^[0-9]*$\"") (argument "x.txt"))
    def write_commands_as_words!
      transform(tree, "(cmd) @node") do |match|
        command_node(text_of_command(match.node))
      end
    end

    def text_of_command(node)
      node.children.reject { |child| child.type == "@" }.map(&:text).join(" ")
    end

    def command_node(text)
      name, rest = text.strip.split(/\s+/, 2)
      rest = rest.to_s.gsub(/\^\n\s*/, "")
      command = name.match?(/\A[\w.$#-]+\z/) ? token(name.downcase) : build(:argument, *pieces(name))
      return build(:command, command, build(:text, *pieces(rest))) if name.downcase.start_with?("echo")

      build(:command, command, *arguments(rest))
    end

    # Split a command's arguments at the spaces outside quotes. A switch
    # ignores case, and its value doesn't.
    # /T 15  ->  /t (argument 15)
    def arguments(text)
      text.scan(/(?:"[^"]*"?|[^\s"]+)+/).map do |argument|
        switch = argument[%r{\A/[a-z?]+}i]
        next token(argument.downcase) if switch == argument

        build(:argument, *(switch ? [token(switch.downcase)] : []), *pieces(argument.delete_prefix(switch.to_s)))
      end
    end

    # >NUL  ->  (redirection > nul)
    # 2>&1  ->  (redirection 2>&1)
    def write_redirections_as_words!
      transform(tree, "(redirection) @node") do |match|
        items = match.node.children.flat_map do |child|
          case child.type
          when "redirect_op" then [token(child.text.delete(" ").sub(/\A1(?=>)/, ""))]
          when "redirect_target" then child.text.match?(/\A(nul|con)\z/i) ? [token(child.text.downcase)] : pieces(child.text)
          else [token(text_of(child).delete(" "))]
          end
        end
        build(:redirection, *items)
      end
    end

    # Write each `if` as the test it makes, the block it runs and its
    # `else`. `==` compares text and `EQU` compares numbers, so they stay
    # apart.
    # if not defined name set "name=you"  ->  (if not (defined name) (block (set ...)))
    # IF "%a%" EQU "" (...)  ->  (if (compare (operand "\"" (expand a) "\"") equ (operand "\"\"")) (block ...))
    def write_conditions_as_tests!
      transform(tree, "(else_clause) @node") do |match|
        build(:else, *match.node.children.reject { |child| child.type == "fragment" })
      end
      transform(tree, "(if_stmt) @node") { |match| if_node(match.node) }
    end

    def if_node(node)
      leading = node.children.take_while { |child| ["fragment", "if_option"].include?(child.type) }
      header = leading.select { |child| child.type == "fragment" }.map(&:text).join
      option = leading.find { |child| child.type == "if_option" }
      rest = node.children.drop(leading.size).reject { |child| child.type == "fragment" }
      otherwise = rest.last&.type == "else" ? rest.pop : nil
      body = rest.pop
      negated = header.match?(/\bnot\b/i)
      test = if_test(header.downcase, option, rest)
      build(:if, *(negated ? [token("not")] : []), test, body, *[otherwise].compact)
    end

    def if_test(header, option, operands)
      text = operands.map { |operand| operand.text || text_of(operand) }.join
      return build(:defined, *name_parts(text)) if header.match?(/\bdefined\b/)
      return build(:exist, *pieces(text)) if header.match?(/\bexist\b/)
      return build(:errorlevel, *pieces(text)) if header.match?(/\berrorlevel\b/)

      operator = operands.index { |operand| operand.type == "comparison_op" }
      left = operands[0...operator].map(&:text).join
      right = operands[(operator + 1)..].map(&:text).join
      build(:compare, *(option ? [token("/i")] : []), build(:operand, *pieces(left)),
            token(operands[operator].text.downcase), build(:operand, *pieces(right)))
    end

    # Write each `for` as its options, its variable, the items it goes
    # through and its block. cmd.exe splits the items at spaces, commas and
    # semicolons.
    # for /L %%i in (1, 1, 10) do echo %%i  ->  (for /l i (items (item "1") (item "1") (item "10")) (block ...))
    def write_loops_as_variables_and_items!
      transform(tree, "(for_stmt) @node") do |match|
        node = match.node
        options = node.children.find { |child| child.type == "for_options" }
        variable = node.children.find { |child| child.type == "for_variable" }
        items = node.children.find { |child| child.type == "for_set" }
        body = node.children.reject { |child| child.type == "fragment" }.last
        build(:for, *(options ? loop_options(options.text) : []),
              leaf(:loop_variable, variable.text[-1], field: "variable"),
              build(:items, *loop_items(items ? text_of(items) : "")), body)
      end
    end

    def loop_options(text)
      switch, rest = text.split(/\s+/, 2)
      [token(switch.downcase), *(rest ? [build(:argument, *pieces(rest))] : [])]
    end

    def loop_items(text)
      text.scan(/(?:"[^"]*"|[^\s,;="]+)+/).map { |item| build(:item, *pieces(item)) }
    end

    # Write each pair of commands joined by an operator as the operator's
    # node.
    # a && b  ->  (and a b)
    # a || b  ->  (or a b)
    # a & b  ->  (then a b)
    # a | b  ->  (pipe a b)
    def write_joined_commands_by_their_operator!
      transform(tree, "[(cond_exec) (command_sep) (pipe_stmt)] @node") do |match|
        operator = match.node.children.find { |child| !child.named? }&.type
        build(JOINS.fetch(operator), *match.node.named_children)
      end
    end

    # Write the body of every `if`, `else` and `for` as a block, because
    # cmd.exe runs a command in brackets the same as one without them.
    # if x==1 echo one  ->  if x==1 (echo one)
    def write_every_body_as_a_block!
      transform(tree, "(parenthesized) @node") { |match| build(:block, *match.node.named_children) }
      each_node(tree) do |node, _|
        next unless ["if", "else", "for"].include?(node.type)

        last = node.children.rindex { |child| child.named? && !["else", "items", "loop_variable"].include?(child.type) }
        child = node.children[last]
        node.children[last] = build(:block, child) unless child.type == "block" || (node.type == "else" && child.type == "if")
      end
    end

    ### Text ###

    # Split text into its literal parts and the variables it uses.
    # One for %name%, one  ->  "One for " (expand name) ", one"
    def pieces(text)
      result = []
      rest = text
      until rest.empty?
        match = REFERENCE.match(rest)
        literal_text = match ? rest[0...match.begin(0)] : rest
        if match&.[](:loop) && !@loop_letters.include?(match[:loop])
          literal_text = rest[0...(match.begin(0) + 1)]
          rest = rest[(match.begin(0) + 2)..]
          add_text(result, literal_text)
          next
        end
        add_text(result, literal_text)
        break unless match

        result << reference(match)
        rest = match.post_match
      end
      result
    end

    def add_text(result, text)
      return if text.empty?

      text = text.gsub("%%", "%")
      if result.last.is_a?(Rosetta::Engine::Node) && result.last.type == "literal"
        result.last.text += text
      else
        result << literal(text)
      end
    end

    def reference(match)
      if match[:loop]
        build(:loop_reference, *modifier(match[:loop_modifier]), leaf(:loop_variable, match[:loop]))
      elsif match[:argument]
        leaf(:argument, match[:argument].downcase)
      elsif match[:percent]
        build(:expand, *name_parts(match[:percent]), *modifier(match[:percent_modifier]))
      else
        build(:expand_delayed, *name_parts(match[:delayed]), *modifier(match[:delayed_modifier]))
      end
    end

    def modifier(text)
      return [] if text.nil? || text.empty?

      [build(:modifier, *pieces(text))]
    end

    # Split a variable's name into the names and the variables inside it.
    # cmd.exe ignores the case of names.
    # sieve[%i%]  ->  sieve [ (expand i) ]
    def name_parts(text, field: nil)
      result = []
      rest = text
      until rest.empty?
        if (match = rest.match(/\A#{NAME}/o))
          result << leaf(:variable, match[0].downcase, field:)
        elsif (match = reference_at(rest))
          result << reference(match)
        else
          match = rest.match(/\A./m)
          result << token(match[0])
        end
        rest = match.post_match
      end
      result
    end

    ### Arithmetic ###

    # Split the sum of a `set /a` into numbers, operators and variables.
    # Each variable before an assignment is a target, which the sum sets.
    # cmd.exe reads a number that starts with 0x as hex and one that starts
    # with 0 as octal.
    # count += 0x10  ->  (target count) += 16
    def arithmetic_items(text)
      items = []
      rest = text.lstrip
      until rest.empty?
        item, size = number_token(rest) || operator_token(rest) || name_token(rest)
        items << item
        rest = rest[size..].lstrip
      end
      mark_targets(items)
    end

    def number_token(text)
      if (match = text.match(/\A0x\h+/i)) then [leaf(:integer, match[0].to_i(16).to_s), match[0].size]
      elsif (match = text.match(/\A0[0-7]*(?!\d)/)) then [leaf(:integer, match[0].to_i(8).to_s), match[0].size]
      elsif (match = text.match(/\A\d+/)) then [leaf(:integer, match[0]), match[0].size]
      end
    end

    def operator_token(text)
      return if reference_at(text)
      return [token("%"), 2] if text.start_with?("%%")

      operator = OPERATORS.find { |candidate| text.start_with?(candidate) }
      [token(operator), operator.size] if operator
    end

    # A name, with any variables inside it, such as `word[!word:~%%i,1!]`.
    def name_token(text)
      size = 0
      while (match = text[size..].match(/\A[\w$#@.\[\]]+/) || reference_at(text[size..]))
        size += match[0].size
      end
      size = 1 if size.zero?
      [build(:name, *name_parts(text[0...size])), size]
    end

    # The variable that the text starts with, if any. `%%` followed by a
    # letter that no loop uses is a `%`.
    def reference_at(text)
      match = text.match(/\A(?:#{REFERENCE})/o)
      match unless match&.[](:loop) && !@loop_letters.include?(match[:loop])
    end

    def mark_targets(items)
      items.each_with_index.map do |item, index|
        following = items[index + 1]
        next item unless item.type == "name" && following && !following.named? && following.type.end_with?("=")

        build(:target, *item.children.map { |child| child.tap { child.field = "name" if child.type == "variable" } })
      end
    end
  end
end
