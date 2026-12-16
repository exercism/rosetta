require "test_helper"

# Snippets for the snippet commands' tests. RubySnippet works on Ruby's
# tree, and LinesSnippet works on lines.
module SnippetRules
  module Toy
    module Common
      class Spec < Rosetta::Engine::Language
        grammar "ruby"
      end
    end

    module Snippet
      class Spec < Rosetta::Engine::Snippet
        remove :comments
        skip_at_top "require"
      end
    end
  end

  RubySnippet = Toy::Snippet::Spec

  module Lines
    module Snippet
      class Spec < Rosetta::Engine::Snippet
        lines_only
        remove :comments
        skip_at_top "import", "BEGIN" => "END"
        skip_at_bottom "end"
      end
    end
  end

  LinesSnippet = Lines::Snippet::Spec

  def self.parse(source) = Rosetta::Engine::Grammar["ruby"].parse(source, spans: true)
end
