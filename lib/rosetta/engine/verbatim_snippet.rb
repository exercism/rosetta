module Rosetta::Engine
  # The snippet of a track with no language of its own: the code as the
  # student wrote it, cut to the snippet's length.
  class VerbatimSnippet < Snippet
    version 2

    def self.language = nil
  end
end
