# docs/common.md and docs/writing-generate-ast.md define the declarations and
# helpers in this file.
# Tree-sitter's tree keeps every token and every piece of syntactic sugar, but a
# mentor would give the same feedback however a solution is written. So this
# stage turns it into one tree for all syntactic sugar that J reads the same
# way. J can't tell a verb from a noun until it runs, so the grammar gives each
# sentence as a flat run of names, primitives and literals, and only gives
# structure to assignments, brackets, definitions and control structures.
module Rosetta::Languages::J::Common
  class GenerateAST < Rosetta::Engine::GenerateAST
    # Strip the brackets, the braces of a direct definition and the control
    # words that sit in a fixed place, because the node types already show
    # them. Keep each `do.`, because it splits a condition from its body, and
    # either of them can be empty. Keep the words that choose between two
    # kinds of control structure, such as `while.` and `whilst.`.
    # if. a do. b end.  ->  (if_statement (block (expression a)) do. (block (expression b)))
    strip_tokens "(", ")", "{{", "}}", "if.", "elseif.", "else.", "end.", "select.", "try.", "assert.",
                 "for.", "for_", "goto_", "label_", "."

    # J's standard library defines these words as the types of an explicit
    # definition.
    # monad define  ->  3 : 0
    TYPES = {
      "noun" => "0", "adverb" => "1", "conjunction" => "2", "verb" => "3", "monad" => "3", "dyad" => "4"
    }.freeze

    # J gives the arguments and operands of a definition these names.
    ARGUMENTS = ["x", "y", "u", "v", "m", "n"].freeze

    # The types that `{{)v ... }}` and the like give a direct definition.
    DIRECT_TYPES = { ")a" => "1", ")c" => "2", ")m" => "3", ")v" => "3", ")d" => "4" }.freeze

    def call
      tree.tap do
        write_each_definition_header_the_same_way!
        mark_the_names_in_each_assignment_to_a_string!
        mark_the_arguments_of_each_definition!
        write_each_direct_definition_as_an_explicit_one!
        mark_each_loop_index!
        write_each_string_and_text_as_its_value!
        write_each_number_as_its_value!
        mark_each_list_of_numbers!
      end
    end

    private
    # Write the type of each explicit definition as its number, and drop the
    # `: 0` or `define` after it. Keep the `:` that splits the monadic body
    # from the dyadic one.
    # verb define  ->  (explicit_definition 3 (body ...))
    # 0 : 0  ->  (explicit_noun 0 "text")
    def write_each_definition_header_the_same_way!
      each_node(tree) do |node, _|
        next unless ["explicit_definition", "explicit_noun"].include?(node.type)

        type = node.children.find { |child| child.type == "explicit_type" }
        next unless type

        type.text = TYPES.fetch(type.text, type.text)
        node.children = node.children.drop_while { |child| child.field.nil? || child.field == "type" }.unshift(type)
      end
    end

    # Give `x`, `y`, `u`, `v`, `m` and `n` a type of their own inside a
    # definition, so that representation/spec.rb doesn't list them as names.
    # {{ y + 1 }}  ->  (direct_definition (body (expression (argument y) + 1)))
    def mark_the_arguments_of_each_definition!
      each_node(tree) do |node, _|
        next unless ["explicit_definition", "direct_definition"].include?(node.type)

        each_node(node) do |inner, _|
          inner.type = "argument" if inner.type == "identifier" && ARGUMENTS.include?(inner.text)
        end
      end
    end

    # Write each direct definition as the explicit definition that J makes of
    # it. J gives it the type set after `{{)`, or else works out the type from
    # the arguments it uses: a conjunction if it uses `v` or `n`, an adverb if
    # it uses `u` or `m`, a dyad if it uses `x` and has no `:` line, and
    # otherwise a verb. A `:` line on its own, other than the last line,
    # splits the monadic body from the dyadic one.
    # {{ x + y }}  ->  (explicit_definition 4 (body (expression x + y)))
    def write_each_direct_definition_as_an_explicit_one!
      each_node(tree) do |node, _|
        next unless node.type == "direct_definition"

        lines = node[:body]&.children || []
        split = lines[0...-1].index { |line| colon_line?(line) }
        type = node[:type] ? DIRECT_TYPES.fetch(node[:type].text) : direct_type(node, split)
        node.type = "explicit_definition"
        node.children = [leaf(:explicit_type, type, field: :type)]
        if split
          node.children.push(body(lines[0...split], :monad), token(":"), body(lines[(split + 1)..], :dyad))
        elsif lines.any?
          node.children.push(body(lines, :monad))
        end
      end
    end

    def direct_type(node, split)
      used = arguments_used_by(node)
      return "2" if used.intersect?(["v", "n", "v."])
      return "1" if used.intersect?(["u", "m", "u."])
      return "4" if !split && used.include?("x")

      "3"
    end

    # The arguments a definition reads, leaving out those of the definitions
    # inside it, and the ones it only assigns to.
    def arguments_used_by(definition)
      used = Set.new
      stack = definition.children.dup
      until stack.empty?
        node = stack.pop
        next if ["explicit_definition", "direct_definition"].include?(node.type)
        next if node.field == "left"

        used << node.text if node.type == "argument" || (node.type == "primitive" && ["u.", "v."].include?(node.text))
        stack.concat(node.children)
      end
      used
    end

    # Write each `name_index` inside a `for_name.` loop as the loop's name in
    # a node of its own. The loop sets both names, so representation/spec.rb
    # then renames them together.
    # for_c. y do. c_index end.  ->  (for_statement c (block y) do. (block (loop_index c)))
    def mark_each_loop_index!
      each_node(tree) do |node, _|
        next unless node.type == "for_statement" && node[:name]

        name = node[:name].text
        node.children.each do |child|
          next if child.field == "name"

          each_node(child) do |inner, _|
            inner.children.map! do |item|
              item.type == "identifier" && item.text == "#{name}_index" ? build(:loop_index, leaf(:identifier, name)) : item
            end
          end
        end
      end
    end

    # Write the names in a string on the left of an assignment as names,
    # because J assigns to each of them. A leading backquote assigns the
    # gerund's verbs in turn.
    # 'a b' =: 1 2  ->  (assignment (names a b) =: (expression 1 2))
    # '`f g' =: +`-  ->  (assignment (names ` f g) =: ...)
    def mark_the_names_in_each_assignment_to_a_string!
      each_node(tree) do |node, _|
        next unless node.type == "assignment" && node[:left]&.type == "string"

        text = node[:left].text[1...-1].strip
        gerund = text.start_with?("`")
        names = text.delete_prefix("`").split.map { |name| leaf(:identifier, name) }
        node.replace_child(node[:left], build(:names, *(gerund ? [token("`")] : []), *names))
      end
    end

    # Turn each string and each noun written as text into its value. A
    # string holds a quote as two quotes.
    # 'it''s'  ->  "it's"
    def write_each_string_and_text_as_its_value!
      transform(tree, "(string) @string") { |match| literal(match.node.text[1...-1].gsub("''", "'")) }
      transform(tree, "(text) @text") { |match| literal(match.node.text) }
    end

    # Write each decimal number as its value, with `_` for minus. J compares
    # numbers by value, so `1.0` and `1` are the same. Keep other numbers as
    # written, such as `1j2`, `1r2`, `16bff` and `2x`, because their letters
    # give them another type.
    # 1e3  ->  1000
    # _0.50  ->  _0.5
    def write_each_number_as_its_value!
      each_node(tree) do |node, _|
        next unless node.type == "number" && node.text.match?(/\A_?\d+(\.\d+)?(e_?\d+)?\z/)

        value = Rosetta::Engine::Numbers.decimal(node.text.tr("_", "-"))
        node.text = Rosetta::Engine::Numbers.write_number(value).tr("-", "_") if value
      end
    end

    # Wrap each run of numbers in a node of its own, because J reads the run
    # as one word. So `13!:8 (55)` stays apart from `13!:8 55`, where `!:`
    # takes the whole list `8 55` as its right operand.
    # 4 100 400 | y  ->  (expression (numbers 4 100 400) | y)
    def mark_each_list_of_numbers!
      each_node(tree) do |node, _|
        next if node.type == "numbers"

        node.children = node.children.chunk_while { |a, b| number?(a) && number?(b) }.map do |run|
          run.one? ? run.first : build(:numbers, *run)
        end
      end
    end

    def body(lines, field) = build(:body, *lines).tap { |body| body.field = field.to_s }
    def colon_line?(line) = line.type == "expression" && line.children.one? && line.children.first.text == ":"
    def number?(node) = node.type == "number" && node.field.nil?
  end
end
