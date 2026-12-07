module Rosetta::Engine
  # Removes the code that counts as an import, for a language's
  # representation (see Representation.imports). Every solution that
  # Rosetta sees passes its tests, so it has already loaded everything
  # it needs.
  #
  # If the language lists the forms that can hold imports (see
  # Representation.imports_appear_in), this command drops imports only
  # among a file's top-level code and among the children of those forms.
  # Code elsewhere that looks like an import is data or ordinary code,
  # such as Clojure's `'(require x)` or its keyword lookup `(:require m)`.
  class DropImports
    include Mandate
    include TreeHelpers

    initialize_with :tree, :representation

    def call
      if representation.imports_appear_in.empty?
        drop_imports_everywhere!
      else
        drop_imports_among_children_of!(tree)
      end
      tree
    end

    private
    def drop_imports_everywhere!
      representation.imports.each { |pattern| drop(tree, pattern) }
    end

    # Drop the imports among the node's children, and then among the
    # children of each child that can hold imports.
    # (ns app (:require [clojure.string :as str]))  ->  (ns app)
    def drop_imports_among_children_of!(node)
      node.children.reject! { |child| import?(child) }
      node.children.each { |child| drop_imports_among_children_of!(child) if holds_imports?(child) }
    end

    def import?(node) = representation.imports.any? { |pattern| matches?(pattern, node) }

    def holds_imports?(node) = representation.imports_appear_in.any? { |pattern| matches?(pattern, node) }

    def matches?(pattern, node) = Rosetta::Engine.could_match?(pattern, node.type) && pattern.match(node)
  end
end
