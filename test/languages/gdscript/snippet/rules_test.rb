require "test_helper"

class GDScriptSnippetRulesTest < RosettaTest
  track "gdscript"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      var left = 1



      var right = 2
    SOLUTION
      var left = 1

      var right = 2
    SNIPPET
  end

  def test_keeps_breakpoint
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left, right):
      	breakpoint
      	return left + right
    SOLUTION
      func add(left, right):
      	breakpoint
      	return left + right
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func label(count):
      	return "#%d" % count
    SOLUTION
      func label(count):
      	return "#%d" % count
    SNIPPET
  end

  def test_keeps_multiline_strings_that_are_values
    assert_snippet <<~SOLUTION, <<~SNIPPET
      var text = """Line
      one"""
    SOLUTION
      var text = """Line
      one"""
    SNIPPET
  end

  def test_keeps_strings_that_are_values
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func greet(name):
      	return "Hello, " + name
    SOLUTION
      func greet(name):
      	return "Hello, " + name
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left, right):
      	return left + right # The sum
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      func add(left, right):
      	return left + right
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_removes_docstrings_at_the_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Maths helpers."""

      func add(left, right):
      	return left + right
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_removes_docstrings_in_single_quotes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left, right):
      	'Adds two numbers.'
      	return left + right
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_removes_docstrings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left, right):
      	"""Adds two numbers."""
      	return left + right
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_removes_region_markers
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #region Maths
      func add(left, right):
      	return left + right
      #endregion
    SOLUTION
      func add(left, right):
      	return left + right
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      var count = 1

    SOLUTION
      var count = 1
    SNIPPET
  end

  def test_leap_year_with_docstrings_regions_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      """Leap years."""
      extends Node

      #region Rules
      # Divisible by 4, except centuries



      func is_leap_year(year: int) -> bool:
      	"""Is it a leap year?"""
      	# the rule
      	return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0) # done
      #endregion
    SOLUTION
      extends Node

      func is_leap_year(year: int) -> bool:
      	return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)
    SNIPPET
  end

  def test_greet_with_a_hash_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Greets people
      func greet(name):
      	'Builds the greeting.'
      	var text = "Hello, # " + name # the hash in the string stays
      	return text

      var note = """not a docstring
      because it is a value"""
    SOLUTION
      func greet(name):
      	var text = "Hello, # " + name
      	return text

      var note = """not a docstring
      because it is a value"""
    SNIPPET
  end

  def test_counter_with_blank_lines_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      extends Node

      # A counter
      var count = 0 # starts at zero


      func increment():
      	count += 1 # adds one
      	breakpoint


    SOLUTION
      extends Node

      var count = 0

      func increment():
      	count += 1
      	breakpoint
    SNIPPET
  end
end
