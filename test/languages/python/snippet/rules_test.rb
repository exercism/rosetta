require "test_helper"

class PythonSnippetRulesTest < RosettaTest
  track "python"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          return f"Hello {name}"

      # Says goodbye

      def farewell(name):
          return f"Goodbye {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"

      def farewell(name):
          return f"Goodbye {name}"
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          return f"Hello {name}"




      def farewell(name):
          return f"Goodbye {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"

      def farewell(name):
          return f"Goodbye {name}"
    SNIPPET
  end

  def test_drops_blank_line_after_class_docstring
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Greeter:
          """Says hello."""

          def greet(self, name):
              return f"Hello {name}"
    SOLUTION
      class Greeter:
          def greet(self, name):
              return f"Hello {name}"
    SNIPPET
  end

  def test_drops_blank_line_after_function_docstring
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          """Says hello."""

          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def tag():
          return "#1"
    SOLUTION
      def tag():
          return "#1"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import math
      LIMIT = 10
      import os

      def area(radius):
          return math.pi * radius ** 2
    SOLUTION
      LIMIT = 10
      import os

      def area(radius):
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_keeps_imports_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def area(radius):
          import math
          return math.pi * radius ** 2
    SOLUTION
      def area(radius):
          import math
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_keeps_strings_that_are_used
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          greeting = "Hello"
          return greeting + name
    SOLUTION
      def greet(name):
          greeting = "Hello"
          return greeting + name
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          greeting = "Hello"  # The start
          return f"{greeting} {name}"
    SOLUTION
      def greet(name):
          greeting = "Hello"
          return f"{greeting} {name}"
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Greets someone
      def greet(name):
          # Builds the text
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_docstrings_in_single_quotes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          '''Says hello.'''
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_docstrings_of_classes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Greeter:
          """Says hello."""
          greeting = "Hello"
    SOLUTION
      class Greeter:
          greeting = "Hello"
    SNIPPET
  end

  def test_removes_docstrings_of_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          """Says hello."""
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_docstrings_of_modules
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Says hello."""


      def greet(name):
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_multi_line_docstrings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          """Says hello.

          Uses the name that it is given.
          """
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_strings_on_their_own
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greet(name):
          greeting = "Hello"
          "A note, not a docstring"
          return f"{greeting} {name}"
    SOLUTION
      def greet(name):
          greeting = "Hello"
          return f"{greeting} {name}"
    SNIPPET
  end

  def test_skips_from_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      from math import pi
      from os import path

      def area(radius):
          return pi * radius ** 2
    SOLUTION
      def area(radius):
          return pi * radius ** 2
    SNIPPET
  end

  def test_skips_imports_below_a_docstring
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Finds areas."""
      import math

      def area(radius):
          return math.pi * radius ** 2
    SOLUTION
      def area(radius):
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_skips_imports_below_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Finds areas
      import math

      def area(radius):
          return math.pi * radius ** 2
    SOLUTION
      def area(radius):
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_skips_imports_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      from math import (
          floor,
          ceil,
      )

      def area(radius):
          return floor(radius)
    SOLUTION
      def area(radius):
          return floor(radius)
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import math
      import os

      def area(radius):
          return math.pi * radius ** 2
    SOLUTION
      def area(radius):
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      def greet(name):
          return f"Hello {name}"
    SOLUTION
      def greet(name):
          return f"Hello {name}"
    SNIPPET
  end

  def test_removes_docs_comments_and_imports_from_a_circle_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Finds the area of a circle."""
      import math
      from os import path

      # The area of a circle
      def area(radius):
          """Returns the area."""
          print(radius)  # Shows the input
          return math.pi * radius ** 2
    SOLUTION
      def area(radius):
          print(radius)
          return math.pi * radius ** 2
    SNIPPET
  end

  def test_removes_hints_comments_and_blank_lines_from_a_greeting_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Greets people
      from typing import List


      def greet(names: List[str]) -> str:
          '''Joins the names.'''
          # Start with nothing
          text = ""
          for name in names:
              text += name  # Add it


          return f"Hello {text}"
    SOLUTION
      def greet(names: List[str]) -> str:
          text = ""
          for name in names:
              text += name

          return f"Hello {text}"
    SNIPPET
  end

  def test_removes_docs_comments_and_imports_from_a_leap_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Leap years."""
      import calendar


      def leap(year):
          # Divisible by 4
          return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)
    SOLUTION
      def leap(year):
          return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)
    SNIPPET
  end
end
