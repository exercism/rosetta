module Rosetta::Engine
  # Removes the indentation that every line of a snippet has, so that code
  # from inside a container starts at the left (see Snippet.unindent). A nil
  # line (left empty by a cut) and a blank line have no indentation to count.
  class Unindent
    include Mandate

    initialize_with :lines

    def call
      width = lines.filter_map { |line| line[/\A[ \t]*/].size unless blank?(line) }.min.to_i
      return lines if width.zero?

      lines.map { |line| blank?(line) ? line : line[width..] }
    end

    private
    def blank?(line) = line.nil? || line.strip.empty?
  end
end
