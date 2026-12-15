module Rosetta::Engine
  # Gives each name marked by RenameUserDefinedNodes its placeholder, and
  # returns the mapping from each placeholder to the name it replaced.
  #
  # It numbers the names in the order they first appear in the tree, which
  # is the order Serialize writes them in. Every leaf with the same name
  # gets the same placeholder. A placeholder loses the leaf's own text,
  # which may have said what kind of name it was (`@x` or `X` in Ruby), so
  # a placeholder for any type of name except the representation's first is
  # written with its type: (instance_variable PLACEHOLDER_1).
  class NumberPlaceholders
    include Mandate

    initialize_with :tree, :representation

    def call
      placeholders = {}
      mapping = {}
      tree.each_descendant do |node|
        next unless node.renamed

        name = representation.name_text(node)
        placeholders[name] ||= "PLACEHOLDER_#{placeholders.size + 1}"
        mapping[placeholders[name]] ||= name.delete_prefix(representation.qualifier(node))
        node.placeholder = written(node, placeholders[name])
      end
      mapping
    end

    private
    # A leaf keeps the prefix it was written with, so a name with an
    # optional prefix keeps it apart from the same name without one. It
    # keeps its qualifier too, and the placeholder replaces only the rest.
    # _year and year  ->  _PLACEHOLDER_1 and PLACEHOLDER_1
    # $global:total  ->  $global:PLACEHOLDER_1
    def written(leaf, placeholder)
      prefix = representation.names[leaf.type]
      text = "#{prefix if leaf.text.start_with?(prefix)}#{representation.qualifier(leaf)}#{placeholder}"
      leaf.type == representation.names.keys.first ? text : "(#{leaf.type} #{text})"
    end
  end
end
