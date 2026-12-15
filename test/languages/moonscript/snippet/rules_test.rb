require "test_helper"

class MoonscriptSnippetRulesTest < RosettaTest
  track "moonscript"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      one = 1



      two = 2
    SOLUTION
      one = 1

      two = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greeting = "one for me -- really"
    SOLUTION
      greeting = "one for me -- really"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      total = 1

      import concat from table
    SOLUTION
      total = 1

      import concat from table
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add = (left, right) -> left + right -- The sum
    SOLUTION
      add = (left, right) -> left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      add = (left, right) -> left + right
    SOLUTION
      add = (left, right) -> left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import concat from table
      import insert from table

      total = 1
    SOLUTION
      total = 1
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      one = 1


    SOLUTION
      one = 1
    SNIPPET
  end

  def test_cleans_a_module_with_imports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Leap years
      import floor from math
      import insert from table

      -- A year is a leap year when it divides by 4,
      -- unless it is a century not divisible by 400.
      is_leap_year = (year) ->
        year % 4 == 0 and (year % 100 != 0 or year % 400 == 0) -- the rule



      {:is_leap_year}
    SOLUTION
      is_leap_year = (year) ->
        year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)

      {:is_leap_year}
    SNIPPET
  end

  def test_cleans_a_function_with_an_import_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import concat from table

      -- Builds the sentence.
      two_fer = (name) ->
        name = name or "you" -- default name

        concat {"One for ", name, ", one for me."}, "" -- joined



      two_fer
    SOLUTION
      two_fer = (name) ->
        name = name or "you"

        concat {"One for ", name, ", one for me."}, ""

      two_fer
    SNIPPET
  end

  def test_cleans_a_class_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- A counter
      class Counter
        new: =>
          @count = 0 -- starts at zero

        -- Adds one
        increment: =>
          @count += 1
          @count


      Counter
    SOLUTION
      class Counter
        new: =>
          @count = 0

        increment: =>
          @count += 1
          @count

      Counter
    SNIPPET
  end
end
