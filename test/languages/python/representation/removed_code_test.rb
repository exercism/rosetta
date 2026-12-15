require "test_helper"

class PythonRepresentationRemovedCodeTest < RosettaTest
  track "python"

  def test_drops_all_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      __all__ = ["area"]
      def area():
          return 1
    SOLUTION
      def area():
          return 1
    SAME
  end

  def test_drops_class_docstrings
    assert_same_representation <<~SOLUTION, <<~SAME
      class Box:
          "Holds a width."
          width = 1
    SOLUTION
      class Box:
          width = 1
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Finds the area
      def area(width):
          # Squares the width
          return width * width  # The result
    SOLUTION
      def area(width):
          return width * width
    SAME
  end

  def test_drops_docstrings_of_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width):
          """Returns the area."""
          return width * width
    SOLUTION
      def area(width):
          return width * width
    SAME
  end

  def test_drops_from_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      from math import pi
      area = pi
    SOLUTION
      area = pi
    SAME
  end

  def test_drops_imports_inside_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      def area():
          import math
          return math.pi
    SOLUTION
      def area():
          return math.pi
    SAME
  end

  def test_drops_imports_with_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      import numpy as np
      from math import sqrt as root
      area = np.sum(root(4))
    SOLUTION
      area = np.sum(root(4))
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import math
      area = math.pi
    SOLUTION
      area = math.pi
    SAME
  end

  def test_drops_main_guards
    assert_same_representation <<~SOLUTION, <<~SAME
      width = 1
      if __name__ == "__main__":
          run(width)
    SOLUTION
      width = 1
    SAME
  end

  def test_drops_module_docstrings
    assert_same_representation <<~SOLUTION, <<~SAME
      """Finds areas."""
      width = 1
    SOLUTION
      width = 1
    SAME
  end

  def test_drops_multi_line_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      from math import (
          floor,
          ceil,
      )
      area = floor(1.5)
    SOLUTION
      area = floor(1.5)
    SAME
  end

  def test_drops_parameter_type_hints
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width: int, height: int = 1):
          return width * height
    SOLUTION
      def area(width, height=1):
          return width * height
    SAME
  end

  def test_drops_print_statements_in_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      if count > 1:
          print(count)
          total = 1
      else:
          print("one")
          total = 0
    SOLUTION
      if count > 1:
          total = 1
      else:
          total = 0
    SAME
  end

  def test_drops_print_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width):
          print(width)
          return width * width
    SOLUTION
      def area(width):
          return width * width
    SAME
  end

  def test_drops_return_type_hints
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width) -> int:
          return width * width
    SOLUTION
      def area(width):
          return width * width
    SAME
  end

  def test_drops_star_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      from math import *
      area = pi
    SOLUTION
      area = pi
    SAME
  end

  def test_drops_type_hints_of_splat_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      def total(*numbers: int, **options: str):
          return numbers
    SOLUTION
      def total(*numbers, **options):
          return numbers
    SAME
  end

  def test_drops_variable_type_hints
    assert_same_representation <<~SOLUTION, <<~SAME
      width: int = 1
    SOLUTION
      width = 1
    SAME
  end

  def test_keeps_future_imports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      from __future__ import annotations
      area = 1
    SOLUTION
      area = 1
    DIFFERENT
  end

  def test_keeps_other_name_checks
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      width = 1
      if __name__ == "other":
          run(width)
    SOLUTION
      width = 1
    DIFFERENT
  end

  def test_keeps_print_calls_that_are_used
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      result = print(width)
    SOLUTION
      result = show(width)
    DIFFERENT
  end

  def test_keeps_strings_after_the_first_statement
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def area(width):
          result = width * width
          "A note, not a docstring"
          return result
    SOLUTION
      def area(width):
          result = width * width
          return result
    DIFFERENT
  end

  def test_treats_bare_annotations_as_none
    assert_same_representation <<~SOLUTION, <<~SAME
      width: int
    SOLUTION
      width = None
    SAME
  end

  def test_treats_docstring_only_functions_as_pass
    assert_same_representation <<~SOLUTION, <<~SAME
      def nothing():
          """Does nothing."""
    SOLUTION
      def nothing():
          pass
    SAME
  end

  def test_treats_print_only_bodies_as_pass
    assert_same_representation <<~SOLUTION, <<~SAME
      def log(count):
          print(count)
    SOLUTION
      def log(count):
          pass
    SAME
  end
end
