# docs/representations.md defines the verbs in this file, and
# docs/writing-generate-ast.md defines the helpers.
# Remember that all solutions pass the tests and we don't need to run the code,
# so normalising only has to keep what a mentor would comment on. This stage
# removes the brackets that make no difference to what APL runs.
module Rosetta::Languages::DyalogApl::Representation
  class Normalise < Rosetta::Engine::Normalise
    def call
      super.tap do |root|
        unwrap_brackets_around_one_item!(root)
        unwrap_brackets_around_a_whole_expression!(root)
      end
    end

    private
    # Unwrap brackets that hold one name, literal, primitive, dfn or pair
    # of brackets, because one item is the same with or without them.
    # Brackets around several items stay, because APL can't tell whether
    # they group a strand, a train or a call until it runs.
    # x (2) y  ->  x 2 y
    # x (2 3) y  ->  x (2 3) y
    def unwrap_brackets_around_one_item!(root)
      transform(root, "(parenthesis) @brackets") do |match|
        items = items_in(match.node)
        items.first if items&.one?
      end
    end

    # Unwrap brackets that hold a whole expression, such as a whole statement
    # or the whole right side of an assignment. Keep them on the left side of
    # an assignment, where `(2↑x)←0` changes part of `x`.
    # x←(1 2 3)  ->  x←1 2 3
    # {(⍵+1)}  ->  {⍵+1}
    def unwrap_brackets_around_a_whole_expression!(root)
      each_node(root) do |node, _|
        next unless node.children.one? && node.type != "assign_left"

        items = items_in(node.children.first)
        node.children = items if items
      end
    end

    # Return the items inside brackets that only group. Brackets around an
    # assignment stay, because `{(x←⍵)}` returns a value and `{x←⍵}` doesn't.
    def items_in(node)
      return unless node.type == "parenthesis" && node.children.one?

      items = node.children.first.children
      items unless items.any? { |item| item.type == "assignment" }
    end
  end
end
