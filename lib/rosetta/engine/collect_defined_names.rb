module Rosetta::Engine
  # Returns the text of every name defined in the trees. A language's
  # representation says which nodes define a name (see
  # Representation.names_defined_by), and this command asks every node in
  # turn. With `members: true`, it returns the text of every member defined
  # in the trees instead (see Representation.members_defined_by).
  class CollectDefinedNames
    include Mandate

    initialize_with :trees, :representation, members: false

    def call
      names = Set.new
      trees.each do |tree|
        tree.each_descendant do |node|
          defined(node).each { |leaf| names << representation.name_text(leaf) }
        end
      end
      names
    end

    private
    def defined(node) = members ? representation.members_defined_by(node) : representation.names_defined_by(node)
  end
end
