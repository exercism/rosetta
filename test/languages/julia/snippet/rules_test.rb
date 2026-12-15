require "test_helper"

class JuliaSnippetRulesTest < RosettaTest
  track "julia"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double(number) = number * 2



      triple(number) = number * 3
    SOLUTION
      double(number) = number * 2

      triple(number) = number * 3
    SNIPPET
  end

  def test_keeps_a_string_before_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function answer(flag)
          if flag
              "yes"
          else
              "no" # The answer
          end
      end
    SOLUTION
      function answer(flag)
          if flag
              "yes"
          else
              "no"
          end
      end
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      tag(name) = "#$name"
    SOLUTION
      tag(name) = "#$name"
    SNIPPET
  end

  def test_keeps_includes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double(number) = number * 2
      include("more.jl")
    SOLUTION
      double(number) = number * 2
      include("more.jl")
    SNIPPET
  end

  def test_keeps_the_string_that_a_function_returns
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function greet(name)
          "Hello, $name"
      end
    SOLUTION
      function greet(name)
          "Hello, $name"
      end
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #= Adds two numbers =#
      add(left, right) = left + right
    SOLUTION
      add(left, right) = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(left, right) = left + right # The sum
    SOLUTION
      add(left, right) = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      function add(left, right)
          # Add them
          left + right
      end
    SOLUTION
      function add(left, right)
          left + right
      end
    SNIPPET
  end

  def test_removes_docstrings_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function double(number)
          "Doubles a number."
          number * 2
      end
    SOLUTION
      function double(number)
          number * 2
      end
    SNIPPET
  end

  def test_removes_docstrings_of_fields
    assert_snippet <<~SOLUTION, <<~SNIPPET
      struct Point
          "The width."
          width::Int
      end
    SOLUTION
      struct Point
          width::Int
      end
    SNIPPET
  end

  def test_removes_docstrings_of_modules
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Does maths."
      module Maths

      double(number) = number * 2

      end
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_removes_docstrings_with_prefixes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      raw"Doubles a number."
      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_removes_docstrings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Doubles a number."
      function double(number)
          number * 2
      end
    SOLUTION
      function double(number)
          number * 2
      end
    SNIPPET
  end

  def test_removes_triple_quoted_docstrings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """
          double(number)

      Doubles a number.
      """
      function double(number)
          number * 2
      end
    SOLUTION
      function double(number)
          number * 2
      end
    SNIPPET
  end

  def test_shows_the_code_inside_a_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths

      double(number) = number * 2

      end
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_exports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export double

      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_imports_inside_a_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Maths

      using Dates
      export double

      double(number) = number * 2

      end
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Base: show

      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include("helpers.jl")

      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_several_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include("helpers.jl")
      using Dates
      export double

      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_skips_using
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using Dates

      double(number) = number * 2
    SOLUTION
      double(number) = number * 2
    SNIPPET
  end

  def test_cleans_a_module_with_docstrings_imports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Leap years."
      module Leap

      using Dates
      import Base: show
      export is_leap_year

      """
          is_leap_year(year)

      Says whether the year is a leap year.
      """
      function is_leap_year(year)
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) # the rule
      end

      end
    SOLUTION
      function is_leap_year(year)
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      end
    SNIPPET
  end

  def test_cleans_a_function_with_includes_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Two fer
      include("helpers.jl")
      using Printf

      #= Builds the sentence
      for a name. =#
      function two_fer(name = "you")
          "One for $name, one for me." # The classic line
      end

      two_fer("Ann")
      include("more.jl")
    SOLUTION
      function two_fer(name = "you")
          "One for $name, one for me."
      end

      two_fer("Ann")
      include("more.jl")
    SNIPPET
  end

  def test_cleans_a_struct_with_docstrings_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using Statistics

      "A point on a grid."
      struct Point
          "The row."
          row::Int
          "The column."
          column::Int
      end

      # Moves the point to the right
      function move_right(point::Point) # one step
          Point(point.row, point.column + 1)
      end



      export Point, move_right
    SOLUTION
      struct Point
          row::Int
          column::Int
      end

      function move_right(point::Point)
          Point(point.row, point.column + 1)
      end

      export Point, move_right
    SNIPPET
  end
end
