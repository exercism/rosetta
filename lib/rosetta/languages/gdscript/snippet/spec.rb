# The website shows the first lines of each solution on its card. This file
# says what to leave out of a GDScript solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::GDScript::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 2

    # Remove every comment and docstring, wherever they are.
    remove :comments,   # var x = 1 «# The answer»
           :docstrings  # «"""Says hello."""»

    # Treat a statement that is only a string as a docstring. A code pattern
    # for a string matches every string, so this check is written by hand.
    def self.docstring?(node, _parent) = node.type == "expression_statement" && node.named_children.map(&:type) == ["string"]
  end
end
