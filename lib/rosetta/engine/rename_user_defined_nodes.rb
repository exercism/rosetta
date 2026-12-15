module Rosetta::Engine
  # Marks every name the solution defines, wherever it appears, so that it
  # gets a placeholder (see NumberPlaceholders).
  #
  # It walks the trees twice. The first walk collects the text of every
  # name and every member the solution defines (see CollectDefinedNames).
  # The second walk marks every name with one of those texts: its
  # definition, and every use, call and symbol with the same text.
  #
  # A language can say where its members are defined and used, such as
  # PHP's methods and the name after `->` (see
  # Representation.members_are_defined_by). A name in one of those places
  # is marked if the solution defines a member with its text, and any other
  # name is marked if the solution defines a name with its text. So in a
  # class with a method `max`, PHP's own `max()` keeps its name.
  class RenameUserDefinedNodes
    include Mandate

    initialize_with :trees, :representation

    def call
      trees.each do |tree|
        tree.each_descendant do |node|
          members = representation.member_names_in(node)
          node.children.each do |child|
            next unless representation.name?(child)

            defined = members.any? { |member| member.equal?(child) } ? defined_members : defined_names
            child.renamed = true if defined.include?(representation.name_text(child))
          end
        end
      end
    end

    private
    memoize
    def defined_names = CollectDefinedNames.(trees, representation)

    memoize
    def defined_members = CollectDefinedNames.(trees, representation, members: true)
  end
end
