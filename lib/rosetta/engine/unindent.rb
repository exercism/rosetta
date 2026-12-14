module Rosetta::Engine
  # Removes the indentation that every line of a snippet has, so that code
  # from inside a container starts at the left (see Snippet.unindent). A blank
  # line has no indentation to count. If the lines mix tabs and spaces, it
  # removes only the characters that all of them start with, so the lines stay
  # aligned with each other.
  class Unindent
    include Mandate

    initialize_with :lines

    def call
      indents = lines.reject { |line| blank?(line) }.map { |line| line[/\A[ \t]*/] }
      shortest, longest = indents.minmax
      width = shortest.to_s.each_char.zip(longest.to_s.each_char).take_while { |a, b| a == b }.size
      return lines if width.zero?

      lines.map { |line| blank?(line) ? line : line[width..] }
    end

    private
    def blank?(line) = line.strip.empty?
  end
end
