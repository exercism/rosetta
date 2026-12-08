# docs/common.md and docs/writing-generate-ast.md define the declarations and
# helpers in this file.
# Tree-sitter's tree keeps every token and every piece of syntactic sugar, but a
# mentor would give the same feedback however a solution is written. So this
# stage turns it into one tree for all syntactic sugar that Dyalog APL reads the
# same way. APL can't tell a function from an array until it runs, so the
# grammar gives each expression as a flat run of names, primitives and
# literals, and only gives structure to assignments, dfns, guards, brackets,
# traditional functions and control structures.
module Rosetta::Languages::DyalogApl::Common
  class GenerateAST < Rosetta::Engine::GenerateAST
    # Strip the brackets, the `⋄` between statements, the `:` of a guard, a
    # label or a member and the `∇` around a traditional function, because
    # the node types already show them. Keep each `;`, because it starts a
    # local in the header of a traditional function, and `x[;1]` and `x[1;]`
    # pick a column and a row.
    # {⍵=0:1 ⋄ 2}  ->  (dfn_definition (guard ...) (statement 2))
    strip_tokens "(", ")", "{", "}", "[", "]", "⋄", ":", "::", "∇"

    # Keep the brackets in the header of a traditional function, because
    # `{r}←` makes the result shy, `{a}` makes the left argument optional,
    # and `(a b)` splits the argument into two names.
    keep_tokens "(", ")", "{", "}", in: [:tradfn, :tradop1, :tradop2]

    # The grammar gives these nodes a type of their own inside a dfn or an
    # operator that uses `⍺`, `⍵`, `⍺⍺` or `⍵⍵`.
    PREFIX = /\A(?:dfn|dop1|dop2)_(?!definition\z|identifier\z)/

    # Dyalog reads these characters as the same primitives.
    PRIMITIVES = { "^" => "∧", "∣" => "|" }.freeze

    CONTROL_WORDS = [
      "goto", "if", "elseif", "else", "endif", "select", "case", "caselist", "endselect", "trap", "endtrap",
      "hold", "endhold", "section", "endsection", "with", "endwith", "disposable", "enddisposable", "while",
      "endwhile", "repeat", "endrepeat", "until", "for", "in", "ineach", "endfor", "andif", "orif", "end",
      "continue", "leave", "return", "namespace", "endnamespace", "class", "endclass", "field", "include",
      "using", "interface", "endinterface", "property", "endproperty", "require", "attribute", "signature",
      "implements", "access", "base"
    ].freeze

    # APL has no name for these. They stand for the root and parent
    # namespaces, and for the session's output and input.
    SYSTEM_NAMES = ["#", "##", "⎕", "⍞"].freeze

    def call
      tree.tap do
        give_each_node_the_same_type_inside_and_outside_a_dfn!
        mark_array_notation!
        write_each_string_as_its_value!
        write_each_number_as_its_value!
        write_each_primitive_and_system_name_the_same_way!
        write_each_control_word_the_same_way!
        mark_each_label!
        mark_the_names_in_each_destructuring_assignment!
      end
    end

    private
    # Give each node the type it has outside a dfn, so that the later steps
    # and representation/spec.rb list each type once.
    # {x←⍵}  ->  (dfn_definition (statement (assignment (assign_left x) ← (assign_right ⍵))))
    def give_each_node_the_same_type_inside_and_outside_a_dfn!
      each_node(tree) { |node, _| node.type = node.type.sub(PREFIX, "") if node.named? }
    end

    # Give brackets that hold a `⋄` or a line break a type of their own,
    # because they are array notation, which makes a vector with one item
    # for each statement. Then drop the text between the items.
    # (1 2 ⋄)  ->  (vector (statement 1 2))
    # (1 2)  ->  (parenthesis (statement 1 2))
    def mark_array_notation!
      each_node(tree) do |node, _|
        next unless node.type == "parenthesis"

        node.type = "vector" if node.children.any? { |child| child.type == "⋄" || (fragment?(child) && child.text.include?("\n")) }
        node.children.reject! { |child| fragment?(child) }
      end
    end

    def fragment?(node) = node.type == "fragment"

    # Turn each string into its value. A string holds a quote as two quotes.
    # 'it''s'  ->  "it's"
    def write_each_string_as_its_value!
      transform(tree, "(string_literal) @string") do |match|
        literal(match.node.named_children.map(&:text).join.gsub("''", "'"))
      end
    end

    # Write each number as its value, with `J` between the two parts of a
    # complex number. APL compares numbers by value, so `1.0` and `1` are
    # the same.
    # 1E3  ->  1000
    # ¯0.50  ->  -0.5
    # 1j2  ->  1J2
    def write_each_number_as_its_value!
      each_node(tree) do |node, _|
        next unless node.type == "number_literal"

        parts = node.text.split(/j/i).map { |part| Rosetta::Engine::Numbers.decimal(part.tr("¯", "-")) }
        node.text = parts.map { |part| Rosetta::Engine::Numbers.write_number(part) }.join("J") if parts.all?
      end
    end

    # Write `^` as `∧` and `∣` as `|`, and write each system name in capitals,
    # because Dyalog ignores its case. Give `#`, `##`, `⎕` and `⍞` a type of
    # their own, so that representation/spec.rb doesn't list them as names.
    # a^b  ->  a∧b
    # ⎕io  ->  ⎕IO
    def write_each_primitive_and_system_name_the_same_way!
      each_node(tree) do |node, _|
        case node.type
        when "primitive" then node.text = PRIMITIVES.fetch(node.text, node.text)
        when "system_command" then node.text = node.text.upcase
        when "identifier" then node.type = "system_name" if SYSTEM_NAMES.include?(node.text)
        end
      end
    end

    # Write each control word in lower case, because Dyalog ignores its
    # case, and write each `:End` as the full word.
    # :IF a  ->  :if a
    # :End  ->  :endif
    def write_each_control_word_the_same_way!
      each_node(tree) do |node, parent|
        next unless node.leaf? && node.named? && CONTROL_WORDS.include?(node.type)

        node.type = parent.type.delete_suffix("_statement") if node.type == "end"
        node.text = ":#{node.type}"
      end
    end

    # Wrap each label in a node of its own, so that representation/spec.rb
    # can list it. The grammar gives the label's `:` as an empty statement,
    # so drop that.
    # again: →again  ->  (label again) (branch_statement → (branch_expression again))
    def mark_each_label!
      each_node(tree) do |node, _|
        node.children.reject! { |child| child.type == "statement" && child.leaf? }
        node.children.map! { |child| child.type == "label" && child.leaf? ? label(child) : child }
      end
    end

    def label(node) = build(:label, leaf(:identifier, node.text)).tap { |label| label.field = node.field }

    # Write the names of a destructuring assignment straight into the
    # assignment's left side, and give each nested group of names the same
    # type, so that representation/spec.rb can list them. Other brackets on
    # the left side stay, such as those of `(2↑x)←0`.
    # (a b)←1 2  ->  (assignment (assign_left a b) ← (assign_right 1 2))
    # (a (b c))←x  ->  (assignment (assign_left a (assign_left b c)) ← (assign_right x))
    def mark_the_names_in_each_destructuring_assignment!
      each_node(tree) do |node, _|
        next unless node.type == "assign_left" && node.children.one? && names_in_brackets?(node.children.first)

        node.children = names_of(node.children.first)
      end
    end

    def names_in_brackets?(node)
      return false unless node.type == "parenthesis" && node.named_children.one?

      node.named_children.first.children.all? { |child| child.type == "identifier" || names_in_brackets?(child) }
    end

    def names_of(brackets)
      items = brackets.named_children.first.children
      return names_of(items.first) if items.one? && items.first.type == "parenthesis"

      items.map { |item| item.type == "identifier" ? item : build(:assign_left, *names_of(item)) }
    end
  end
end
