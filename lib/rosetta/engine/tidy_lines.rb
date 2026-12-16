module Rosetta::Engine
  # Tidies a snippet's lines after the cuts. It drops the nil lines (left
  # empty by a cut) and the blank lines at the top, and turns each run of
  # blank lines into one.
  #
  # If lines are cut straight after a line that opens a block, the blank
  # lines after them go too, as they only separated the removed lines from
  # the code below. So `defmodule TwoFer do`, a `@moduledoc` and a blank line
  # become `defmodule TwoFer do`, with the next line of code straight after
  # it. A line opens a block if the next line of code is indented under it.
  class TidyLines
    include Mandate

    initialize_with :lines

    def call
      kept = []
      blank = false
      cut_after_code = false
      lines.each do |line|
        if line.nil?
          cut_after_code = true unless blank
        elsif line.strip.empty?
          blank = true
        else
          kept << "\n" if blank && kept.any? && !(cut_after_code && indented_under?(line, kept.last))
          kept << line
          blank = cut_after_code = false
        end
      end
      kept
    end

    private
    def indented_under?(line, above)
      indent(line).length > indent(above).length && indent(line).start_with?(indent(above))
    end

    def indent(line) = line[/\A[ \t]*/]
  end
end
