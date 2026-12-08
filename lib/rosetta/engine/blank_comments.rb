module Rosetta::Engine
  # Replaces each comment in the source with spaces, for a grammar that
  # doesn't know the language's comments, as Factor's reads `! a note` as
  # words (see Language.comment_text). A match of outside, such as a string,
  # stays as it is, so a comment marker inside it is still code. Each byte
  # becomes a space, and line breaks stay, so every other node keeps its
  # place in the source.
  class BlankComments
    include Mandate

    initialize_with :source, :pattern, outside: nil

    # The byte ranges of the comments in the source, for the snippet to cut
    # out.
    def self.ranges(source, pattern, outside: nil)
      ranges = []
      source.scan(matcher(pattern, outside)) do
        match = Regexp.last_match
        ranges << Range.new(*match.byteoffset(0), true) unless outside && match[1]
      end
      ranges
    end

    def self.matcher(pattern, outside) = outside ? Regexp.new("(#{outside})|#{pattern}") : pattern

    def call
      source.gsub(self.class.matcher(pattern, outside)) do |match|
        next match if outside && Regexp.last_match(1)

        match.gsub(/[^\n]/) { |char| " " * char.bytesize }
      end
    end
  end
end
