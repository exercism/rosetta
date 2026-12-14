require "test_helper"

class SnippetTest < Minitest::Test
  # A Ruby snippet, unless a track is given.
  def snippet(solution_files, exercise_files = {}, track: "ruby")
    solution_files = { "solution" => solution_files } if solution_files.is_a?(String)
    Rosetta::Generate.(track, solution_files, outputs: [:snippet], exercise_files:)[:snippet][:snippet]
  end

  def config(*solution) = { ".meta/config.json" => { files: { solution: } }.to_json }

  ### The main file ###

  def test_uses_the_first_solution_file_in_the_config_that_the_student_submitted
    files = { "a.rb" => "a = 1\n", "b.rb" => "b = 1\n", "c.rb" => "c = 1\n" }
    assert_equal "c = 1\n", snippet(files, config("missing.rb", "c.rb", "b.rb"))
  end

  def test_uses_the_first_solution_file_if_the_config_names_none_of_them
    files = { "b.rb" => "b = 1\n", "a.rb" => "a = 1\n" }
    assert_equal "a = 1\n", snippet(files)
    assert_equal "a = 1\n", snippet(files, config("missing.rb"))
    assert_equal "a = 1\n", snippet(files, { ".meta/config.json" => "not json" })
    assert_equal "a = 1\n", snippet(files, { ".meta/config.json" => '{"files": ["b.rb"]}' })
  end

  ### What is removed ###

  def test_removes_comments_everywhere
    code = <<~RUBY
      # frozen_string_literal: true

      =begin
      Write your code for the 'Leap' exercise in this file.
      =end
      class Year # A year
        # Is it a leap year?
        def self.leap?(year) = (year % 4).zero? # Every fourth year
      end
    RUBY
    expected = <<~RUBY
      class Year
        def self.leap?(year) = (year % 4).zero?
      end
    RUBY
    assert_equal expected, snippet(code)
  end

  def test_skips_requires_only_at_the_top
    code = <<~RUBY
      require 'set'
      # The other file
      require_relative "helpers"

      requirement = 1
      require 'json'
    RUBY
    assert_equal "requirement = 1\nrequire 'json'\n", snippet(code)
  end

  def test_skips_a_require_that_spans_lines
    assert_equal "x = 1\n", snippet("require(\n  'set'\n)\nx = 1\n")
  end

  ### Lines ###

  def test_drops_blank_lines_at_the_top_and_collapses_runs_of_blank_lines
    code = "\n\n\na = 1\n\n\n\nb = 2\n# A comment\n\nc = 3\n\n\n"
    assert_equal "a = 1\n\nb = 2\n\nc = 3\n", snippet(code)
  end

  def test_drops_lines_left_empty_by_a_removal
    assert_equal "a = 1\nb = 2\n", snippet("a = 1\n  # A comment\nb = 2\n")
  end

  def test_keeps_the_first_15_lines
    code = (1..20).map { |n| "x#{n} = #{n}\n" }.join
    assert_equal (1..15).map { |n| "x#{n} = #{n}\n" }.join, snippet(code)
  end

  def test_cuts_lines_after_200_characters
    assert_equal "#{'a' * 200}\n", snippet("#{'a' * 250}\n")
    assert_equal "a" * 200, snippet("a" * 250)
    assert_equal "#{'a' * 200}\n", snippet("#{'a' * 200}\n")
  end

  def test_counts_characters_when_it_cuts_a_line
    line = "x = \"#{'é' * 300}\""
    result = snippet("#{line}\n")
    assert_equal "#{line[0, 200]}\n", result
    assert_equal "é", result[199]
    assert_predicate result, :valid_encoding?
  end

  ### Files that don't parse ###

  def test_a_file_that_does_not_parse_gets_its_code_as_written
    code = "\n# A comment\nrequire 'set'\n\n\ndef x( # Oops\n#{"y\n" * 20}"
    assert_equal code.lines.first(15).join, snippet(code)
  end

  def test_a_file_that_nests_too_deeply_gets_its_code_as_written
    code = "# A comment\n#{'[' * 2_000}#{']' * 2_000}\n"
    assert_equal "# A comment\n#{'[' * 200}\n", snippet(code)
  end

  def test_a_language_that_works_on_lines_gets_the_code_as_written_if_it_does_not_parse
    code = "namespace Leap\n\n-- A comment\ndef x := (\n\nend Leap\n"
    assert_equal code, snippet(code, track: "lean")
  end

  def test_a_file_that_is_too_large_gets_its_first_lines
    code = "# A comment\n#{"x = 1\n" * 40_000}"
    assert_equal "# A comment\n#{"x = 1\n" * 14}", snippet(code)
  end

  def test_a_file_that_does_not_parse_still_has_its_lines_cut
    assert_equal "def x(#{'a' * 194}\n", snippet("def x(#{'a' * 300}\n")
  end

  ### Other languages ###

  def test_every_language_has_a_snippet
    Rosetta::Languages.registry.values.uniq.each do |language|
      refute_equal Rosetta::Engine::VerbatimSnippet, Rosetta::Languages.snippet_for(language.tracks.first), language.name
    end
  end

  def test_every_track_gets_a_snippet
    %w[ruby python cobol kotlin odin].each do |track|
      assert_equal "x\n", snippet("x\n", track:), track
    end
  end

  def test_removes_docstrings
    code = <<~PYTHON
      """The module's docstring."""
      import os

      def f():
          """The function's docstring."""
          x = "A string that is used"
          return x
    PYTHON
    expected = <<~PYTHON
      def f():
          x = "A string that is used"
          return x
    PYTHON
    assert_equal expected, snippet(code, track: "python")
  end

  def test_removes_elixir_docs
    code = <<~ELIXIR
      defmodule Leap do
        @moduledoc """
        Leap years.
        """

        @doc "Is it a leap year?"
        @spec leap_year?(integer) :: boolean
        def leap_year?(year), do: rem(year, 4) == 0
      end
    ELIXIR
    expected = <<~ELIXIR
      defmodule Leap do

        @spec leap_year?(integer) :: boolean
        def leap_year?(year), do: rem(year, 4) == 0
      end
    ELIXIR
    assert_equal expected, snippet(code, track: "elixir")
  end

  def test_skips_only_the_header_of_a_container
    code = "module Leap\n\nopen System\n\n// The answer\nlet leapYear year = true\n"
    assert_equal "let leapYear year = true\n", snippet(code, track: "fsharp")
  end

  def test_skips_a_namespace_header_and_its_closing_brace
    code = "#include <string>\n\nnamespace leap {\n\nusing namespace std;\n\n" \
           "bool is_leap(int y) { return y % 4 == 0; }\n\n}  // namespace leap\n"
    assert_equal "bool is_leap(int y) { return y % 4 == 0; }\n", snippet(code, track: "cpp")
  end

  def test_keeps_the_containers_if_skipping_leaves_nothing
    code = "#include \"list_ops.h\"\n\nnamespace list_ops {\n\n}  // namespace list_ops\n"
    assert_equal "namespace list_ops {\n\n}\n", snippet(code, track: "cpp")
  end

  def test_skips_the_closing_line_of_a_container_and_removes_the_indentation_inside_it
    code = ":Namespace HighScores\n\n    ⍝ The last score\n    Latest←{\n        ⊃⌽⍵\n    }\n\n    Best←{⌈/⍵}\n\n:EndNamespace\n"
    assert_equal "Latest←{\n    ⊃⌽⍵\n}\n\nBest←{⌈/⍵}\n", snippet(code, track: "dyalog-apl")
    assert_equal "Best←{⌈/⍵}\n", snippet(":namespace Scores\n  Best←{⌈/⍵}\n:end\n", track: "dyalog-apl")
  end

  def test_keeps_a_container_with_a_closing_line_if_skipping_leaves_nothing
    code = ":Namespace HighScores\n    ⍝ Your code goes here\n:EndNamespace\n"
    assert_equal ":Namespace HighScores\n:EndNamespace\n", snippet(code, track: "dyalog-apl")
  end

  def test_removes_the_indentation_shared_by_the_lines_it_shows
    lines = Array.new(15) { |i| "    int n#{i} = #{i};\n" }
    code = "class A {\n#{lines.join}int last = 15;\n}\n"
    assert_equal lines.map(&:lstrip).join, snippet(code, track: "java")
  end

  def test_shows_the_code_inside_a_java_class
    code = <<~JAVA
      package leap;

      import java.util.List;

      /** Leap years. */
      @SuppressWarnings("unused")
      public final class Leap<T>
          implements Runnable
      { // The answer

          private int count = 0;

          public boolean isLeapYear(int year) {
              return year % 4 == 0;
          }
      };
    JAVA
    expected = <<~JAVA
      private int count = 0;

      public boolean isLeapYear(int year) {
          return year % 4 == 0;
      }
    JAVA
    assert_equal expected, snippet(code, track: "java")
  end

  def test_keeps_the_headers_of_types_inside_a_java_class
    code = "class A {\n    enum Color { RED }\n\n    static class B {\n        int x;\n    }\n}\n"
    assert_equal "enum Color { RED }\n\nstatic class B {\n    int x;\n}\n", snippet(code, track: "java")
  end

  def test_keeps_the_headers_if_a_java_file_has_several_types
    [
      "class A {\n    int x;\n}\n\nclass B {\n    int y;\n}\n",
      "class A {\n    int x;\n}\n\nrecord B(int y) {\n}\n",
      "interface A {\n    int x();\n}\n\nclass B {\n    int y;\n}\n"
    ].each { |code| assert_equal code, snippet(code, track: "java") }
  end

  def test_keeps_the_header_of_a_java_enum_record_or_interface
    [
      "enum Color {\n    RED\n}\n",
      "public record Point(int x, int y) {\n    int sum() { return x + y; }\n}\n",
      "interface Shape {\n    int area();\n}\n"
    ].each { |code| assert_equal code, snippet(code, track: "java") }
  end

  def test_keeps_a_java_class_with_nothing_inside
    assert_equal "class A {\n}\n", snippet("import java.util.List;\n\nclass A {\n    // To do\n}\n", track: "java")
  end

  def test_removes_a_comment_that_spans_several_lines
    code = "#!/usr/bin/ijconsole\nrequire 'strings'\n\nNote 'leap'\nA year divides by 4.\n)\nleapYear =: 0 = 4&| NB. Not quite\n"
    assert_equal "leapYear =: 0 = 4&|\n", snippet(code, track: "j")
  end

  def test_skips_a_hash_bang_line_that_the_grammar_reads_as_code
    code = "#!/usr/bin/env lua\n-- Leap\nlocal M = {}\n\nfunction M.size(x) return #x end\n\nreturn M\n"
    assert_equal "local M = {}\n\nfunction M.size(x) return #x end\n\nreturn M\n", snippet(code, track: "lua")
  end

  def test_skips_the_punctuation_between_skipped_statements
    assert_equal "sub f { }\n", snippet("unit module Leap;\nuse Test;\n\nsub f { }\n", track: "raku")
  end

  def test_keeps_a_keyword_token_at_the_top
    assert_equal "pub fn f() void {}\n", snippet("const std = @import(\"std\");\n\npub fn f() void {}\n", track: "zig")
  end

  def test_a_language_that_works_on_lines_skips_a_block_at_the_top
    code = "CLASS zcl_leap DEFINITION PUBLIC.\n  PUBLIC SECTION.\nENDCLASS.\n\n" \
           "CLASS zcl_leap IMPLEMENTATION.\n  METHOD leap.\n  ENDMETHOD.\nENDCLASS.\n"
    assert_equal "  METHOD leap.\n  ENDMETHOD.\nENDCLASS.\n", snippet(code, track: "abap")
  end

  def test_a_language_that_works_on_lines_removes_the_comments_found_in_the_tree
    code = "namespace Leap\n\n/-- Is it a leap year? -/\ndef x := 1 /- inline -/\n\n" \
           "/- A block\n   comment -/\ndef y := 2\n\nend Leap\n"
    assert_equal "def x := 1\n\ndef y := 2\n", snippet(code, track: "lean")
  end

  def test_removes_a_comment_after_a_string_that_holds_the_other_quote
    code = "CLASS zcl_a IMPLEMENTATION.\n  METHOD a.\n    REPLACE ALL OCCURRENCES OF `'` IN a WITH space. \" No quotes\n" \
           "  ENDMETHOD.\nENDCLASS.\n"
    expected = "  METHOD a.\n    REPLACE ALL OCCURRENCES OF `'` IN a WITH space.\n  ENDMETHOD.\nENDCLASS.\n"
    assert_equal expected, snippet(code, track: "abap")
  end

  def test_skips_the_statements_at_the_top_of_a_container_with_a_body_node
    code = "module Leap\n\nusing Dates\nexport is_leap_year\n\nis_leap_year(y) = y % 4 == 0\n\nend\n"
    assert_equal "is_leap_year(y) = y % 4 == 0\n", snippet(code, track: "julia")
  end

  def test_skips_julias_includes_at_the_top
    code = "include(\"helpers.jl\")\nusing Dates\n\nf(x) = x\ninclude(\"more.jl\")\n"
    assert_equal "f(x) = x\ninclude(\"more.jl\")\n", snippet(code, track: "julia")
  end

  def test_removes_julias_docstrings
    code = <<~'JULIA'
      "Leap years."
      module Leap

      """
          name(x)

      Says the name.
      """
      function name(x)
          "The $x"
      end

      raw"A point."
      struct Point
          "The width."
          x::Int
      end

      end
    JULIA
    expected = <<~'JULIA'
      function name(x)
          "The $x"
      end

      struct Point
          x::Int
      end
    JULIA
    assert_equal expected, snippet(code, track: "julia")
  end

  def test_keeps_a_string_that_a_julia_function_returns
    code = "function f(x)\n    if x\n        \"yes\"\n    else\n        \"no\" # The answer\n        # The end\n    end\nend\n"
    assert_equal "function f(x)\n    if x\n        \"yes\"\n    else\n        \"no\"\n    end\nend\n", snippet(code, track: "julia")
  end

  def test_skips_the_separator_that_the_tree_leaves_out_after_a_skipped_statement
    code = "library(stringr); library(purrr)\n\nf <- function(x) x\n"
    assert_equal "f <- function(x) x\n", snippet(code, track: "r")
  end

  def test_removes_the_comments_that_the_grammar_blanks_out
    code = "USING: math ;\n! A comment\n: answer ( -- n ) 42 ; ! The answer\n\"! a string\" drop\n"
    assert_equal "USING: math ;\n: answer ( -- n ) 42 ;\n\"! a string\" drop\n", snippet(code, track: "factor")
  end

  def test_removes_cobols_comment_lines
    code = "       IDENTIFICATION DIVISION.\n      * A comment\n       PROGRAM-ID. LEAP.\n"
    assert_equal "       IDENTIFICATION DIVISION.\n       PROGRAM-ID. LEAP.\n", snippet(code, track: "cobol")
  end

  def test_skips_the_lines_that_continue_a_skipped_line
    code = "module Zipper (\n    zipper,\n\n    fromTree\n) where\n\nimport Data.List\n  (sort)\n\nzipper = 1\n"
    assert_equal "zipper = 1\n", snippet(code, track: "purescript")
  end

  def test_removes_lines_that_start_with_a_word_wherever_they_are
    code = ".globl recite\n\n.data\nlyrics: .asciiz \"x\"\n\n.text\nrecite:\n        jr $ra\n"
    assert_equal "lyrics: .asciiz \"x\"\n\nrecite:\n        jr $ra\n", snippet(code, track: "mips")
  end

  def test_skips_lines_at_the_bottom
    assert_equal "def x := 1\n", snippet("import Std\nnamespace Leap\n\ndef x := 1\n\nend Leap\n", track: "lean")
  end

  ### Tracks with no language of their own ###

  def test_a_track_with_no_language_gets_its_code_as_written
    code = "\ninclude builtins/timedate.e\n\n\n-- A comment\n#{"x\n" * 20}"
    output = Rosetta::Generate.("phix", { "leap.ex" => code }, outputs: [:snippet])
    assert_equal({ snippet: code.lines.first(15).join, version: Rosetta::Engine::VerbatimSnippet.version }, output[:snippet])
  end

  ### Rules ###

  def test_rejects_unknown_rules
    assert_raises(ArgumentError) { Class.new(Rosetta::Engine::Snippet).remove(:strings) }
  end

  def test_the_main_file_is_parsed_once_for_the_snippet_and_the_representation
    source = "# A comment\nx = 1\n"
    parses = 0
    counting = Module.new do
      define_method(:parse) do |code, **options|
        parses += 1 if code == source
        super(code, **options)
      end
    end
    Rosetta::Engine::Grammar["ruby"].singleton_class.prepend(counting)
    output = Rosetta::Generate.("ruby", { "a.rb" => source }, outputs: %i[representation snippet])
    assert_equal 1, parses
    assert_equal "x = 1\n", output[:snippet][:snippet]
    assert_equal Rosetta::Generate.("ruby", { "a.rb" => "x = 1\n" }, outputs: %i[representation]), output.slice(:representation)
  ensure
    counting&.send(:remove_method, :parse)
  end

  def test_a_bug_in_a_rule_gives_the_snippet_an_error
    broken = Class.new(Rosetta::Engine::VerbatimSnippet) { def call = raise("Oops") }
    original = Rosetta::Languages.method(:snippet_for)
    Rosetta::Languages.define_singleton_method(:snippet_for) { |*| broken }
    output = nil
    _, log = capture_io { output = Rosetta::Generate.("broken", { "a" => "x" }, outputs: %i[snippet]) }
    assert_equal({ version: broken.version, error: { type: "internal_error", class: "RuntimeError",
                                                     message: "One of the snippet's rules raised an error" } }, output[:snippet])
    assert_includes log, "broken"
  ensure
    Rosetta::Languages.define_singleton_method(:snippet_for, original)
  end

  def test_the_snippet_has_its_own_version
    output = Rosetta::Generate.("ruby", { "a.rb" => "x" }, outputs: %i[snippet])
    assert_equal Rosetta::Languages::Ruby::Snippet::Spec.version, output[:snippet][:version]
  end

  def test_a_language_reads_its_comments_and_docstrings_from_its_spec
    fsharp = "module Leap\n/// Says whether the year is a leap year.\nlet leap year = true\n"
    assert_equal "let leap year = true\n", snippet({ "Leap.fs" => fsharp }, track: "fsharp")
    elixir = "defmodule Leap do\n  @doc false\n  def leap?(year), do: true\nend\n"
    assert_equal "defmodule Leap do\n  def leap?(year), do: true\nend\n", snippet({ "leap.ex" => elixir }, track: "elixir")
  end
end
