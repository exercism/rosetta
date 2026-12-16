# The website shows the first lines of each solution on its card. This file
# says what to leave out of a Julia solution's snippet, so that the card
# shows the student's own code. docs/snippets.md explains each declaration.
module Rosetta::Languages::Julia::Snippet
  class Spec < Rosetta::Engine::Snippet
    # Bump the version whenever the snippet of any solution could change.
    version 5

    # Remove every comment and docstring, wherever they are.
    remove :comments,   # x = 1 «# The answer»
           :docstrings  # «"Says hello."»

    # Skip the module header, the imports, the includes and the exports at the
    # top of the file, up to the first other statement.
    skip_at_top "module",  # «module Leap»
                "using",   # «using Test»
                "import",  # «import Base: show»
                "include", # «include("helpers.jl")»
                "export"   # «export is_leap_year»

    # Skip only the header line of a module, and show the code inside it.
    containers module_definition: :block # «module Leap» ...

    # Treat a string with code after it as a docstring. The language's
    # common/spec.rb can't declare it with a code pattern, because a string
    # that ends a function is the value that the function returns.
    def self.docstring?(node, parent)
      return false unless STRINGS.include?(node.type) && BODIES.include?(parent&.type)

      following = parent.named_children.drop_while { |child| !child.equal?(node) }.drop(1)
      following.any? { |child| !comment?(child) }
    end

    STRINGS = %w[string_literal prefixed_string_literal].freeze
    BODIES = %w[source_file block].freeze
    private_constant :STRINGS, :BODIES
  end
end
