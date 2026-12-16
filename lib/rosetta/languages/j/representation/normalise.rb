# docs/representations.md defines the verbs in this file, and
# docs/writing-generate-ast.md defines the helpers.
# Remember that all solutions pass the tests and we don't need to run the code,
# so normalising only has to keep what a mentor would comment on. This stage
# removes text blocks used as comments, and the brackets that make no
# difference to what J runs.
module Rosetta::Languages::J::Representation
  class Normalise < Rosetta::Engine::Normalise
    def call
      super.tap do |root|
        drop_each_text_block_that_is_not_assigned!(root)
        unwrap_brackets_around_one_item!(root)
        unwrap_brackets_around_a_whole_sentence!(root)
      end
    end

    private
    # Drop each `0 : 0` text block that a script doesn't assign to a name,
    # because J programmers use it as a comment of several lines, like
    # `Note`.
    # 0 : 0 ... )  ->  (nothing)
    def drop_each_text_block_that_is_not_assigned!(root)
      root.children.reject! do |statement|
        statement.type == "expression" && statement.children.one? && statement.children.first.type == "explicit_noun"
      end
    end

    # Unwrap brackets that hold one name, literal, primitive, definition or
    # pair of brackets, because one item is the same with or without them.
    # Brackets around several items stay, because they make a train or
    # change the order J runs the words in. Brackets on the left of an
    # assignment stay, because `(x) =: 1` assigns to the names held in `x`.
    # f (2) y  ->  f 2 y
    # (f g h) y  ->  (f g h) y
    def unwrap_brackets_around_one_item!(root)
      each_node(root) do |node, _|
        node.children.map! do |child|
          items = child.field == "left" ? nil : items_in(child)
          items&.one? ? items.first : child
        end
      end
    end

    # Unwrap brackets that hold a whole sentence, such as the whole right side
    # of an assignment, because J runs the sentence in the same way.
    # mean =: (+/ % #)  ->  mean =: +/ % #
    # if. (a = b) do.  ->  if. a = b do.
    def unwrap_brackets_around_a_whole_sentence!(root)
      each_node(root) do |node, _|
        next unless node.type == "expression" && node.children.one?

        items = items_in(node.children.first)
        node.children = items if items
      end
    end

    # Return the items inside brackets that only group. Brackets around an
    # assignment stay, because `(a =. 1) + a` and `a =. 1 + a` differ.
    def items_in(node)
      return unless node.type == "parenthesized_expression" && node.children.one? && node.children.first.type == "expression"

      node.children.first.children
    end
  end
end
