require "test_helper"

class OdinSnippetRulesTest < RosettaTest
  track "odin"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ONE :: 1



      TWO :: 2
    SOLUTION
      ONE :: 1

      TWO :: 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      URL :: "https://exercism.org"
    SOLUTION
      URL :: "https://exercism.org"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      LIMIT :: 10
      import "core:fmt"

      show :: proc() {
      	fmt.println(LIMIT)
      }
    SOLUTION
      LIMIT :: 10
      import "core:fmt"

      show :: proc() {
      	fmt.println(LIMIT)
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SOLUTION
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add :: proc(left, right: int) -> int {
      	return left + right // the sum
      }
    SOLUTION
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SOLUTION
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SNIPPET
  end

  def test_skips_package_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package maths

      import "core:fmt"
      import str "core:strings"

      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SOLUTION
      add :: proc(left, right: int) -> int {
      	return left + right
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      ONE :: 1


    SOLUTION
      ONE :: 1
    SNIPPET
  end

  def test_combines_leap_year_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Leap years follow the Gregorian calendar.
      package leap

      import "core:fmt"

      /* Returns true for a leap year. */
      is_leap_year :: proc(year: int) -> bool {
          // Every fourth year, except centuries not divisible by 400
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) // done
      }
    SOLUTION
      is_leap_year :: proc(year: int) -> bool {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }
    SNIPPET
  end

  def test_combines_two_fer_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package two_fer

      import "core:fmt"
      import "core:strings"

      // Builds the sentence.
      two_fer :: proc(name := "you") -> string {
          /* Nested /* comments */ are fine */
          return fmt.tprintf("One for %s, one for me.", name)


      }
    SOLUTION
      two_fer :: proc(name := "you") -> string {
          return fmt.tprintf("One for %s, one for me.", name)

      }
    SNIPPET
  end

  def test_combines_struct_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package shapes

      // A point on the grid.
      Point :: struct {
          x, y: int, // coordinates
      }

      import "core:math"

      /* The distance from the origin. */
      distance :: proc(p: Point) -> f64 {
          return math.sqrt(f64(p.x * p.x + p.y * p.y))
      }
    SOLUTION
      Point :: struct {
          x, y: int,
      }

      import "core:math"

      distance :: proc(p: Point) -> f64 {
          return math.sqrt(f64(p.x * p.x + p.y * p.y))
      }
    SNIPPET
  end
end
