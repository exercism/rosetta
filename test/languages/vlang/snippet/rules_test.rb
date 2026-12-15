require "test_helper"

class VlangSnippetRulesTest < RosettaTest
  track "vlang"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn link() string {
      	return 'https://exercism.org'
      }
    SOLUTION
      fn link() string {
      	return 'https://exercism.org'
      }
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn double(count int) int {
      	return count * 2
      }

      import math
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }

      import math
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /*
       * Adds two numbers
       */
      fn add(left int, right int) int {
      	return left + right
      }
    SOLUTION
      fn add(left int, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      fn add(left int, right int) int {
      	return left + right // The sum
      }
    SOLUTION
      fn add(left int, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import math
      import strings

      fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    SNIPPET
  end

  def test_skips_module_header_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module main

      import math { abs }

      fn distance(left int, right int) int {
      	return abs(left - right)
      }
    SOLUTION
      fn distance(left int, right int) int {
      	return abs(left - right)
      }
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module main

      fn add(left int, right int) int {
      	return left + right
      }
    SOLUTION
      fn add(left int, right int) int {
      	return left + right
      }
    SNIPPET
  end

  def test_leap_year_with_a_module_import_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module main

      import math

      // Leap years
      /* Divisible by 4,
         except centuries */



      fn is_leap_year(year int) bool {
      	// the rule
      	return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) // done
      }
    SOLUTION
      fn is_leap_year(year int) bool {
      	return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }
    SNIPPET
  end

  def test_greet_with_slashes_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      fn greet(name string) string {
      	return 'Hello, // $name' // the slashes in the string stay
      }

      /* Shouts it */
      fn shout(name string) string {
      	return greet(name).to_upper()
      }

      import strings
    SOLUTION
      fn greet(name string) string {
      	return 'Hello, // $name'
      }

      fn shout(name string) string {
      	return greet(name).to_upper()
      }

      import strings
    SNIPPET
  end

  def test_point_with_imports_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET


      import arrays
      import math { abs }

      struct Point {
      	x int // across
      	y int // up
      }


      fn (point Point) distance() int {
      	return abs(point.x) + abs(point.y)
      }


    SOLUTION
      struct Point {
      	x int
      	y int
      }

      fn (point Point) distance() int {
      	return abs(point.x) + abs(point.y)
      }
    SNIPPET
  end
end
