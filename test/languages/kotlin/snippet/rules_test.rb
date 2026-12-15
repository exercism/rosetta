require "test_helper"

class KotlinSnippetRulesTest < RosettaTest
  track "kotlin"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun one() = 1



      fun two() = 2
    SOLUTION
      fun one() = 1

      fun two() = 2
    SNIPPET
  end

  def test_keeps_annotations_on_declarations
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @JvmStatic
      fun add(left: Int, right: Int) = left + right
    SOLUTION
      @JvmStatic
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      val url = "https://exercism.org"
      val note = "/* not a comment */"
    SOLUTION
      val url = "https://exercism.org"
      val note = "/* not a comment */"
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers.
         It does this by addition. */
      fun add(left: Int, right: Int) = left + right /* The sum */
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fun add(left: Int, right: Int) = left + right // The sum
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      fun add(left: Int, right: Int) = left + right
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /**
       * Adds two numbers.
       * @param left the first number
       */
      fun add(left: Int, right: Int) = left + right
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_removes_nested_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers.
      /* nested */
      still a comment */
      fun add(left: Int, right: Int) = left + right
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_skips_file_annotations
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @file:JvmName("Maths")

      fun add(left: Int, right: Int) = left + right
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import kotlin.math.abs
      import java.time.*

      fun distance(left: Int, right: Int) = abs(left - right)
    SOLUTION
      fun distance(left: Int, right: Int) = abs(left - right)
    SNIPPET
  end

  def test_skips_package_imports_and_annotations
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @file:JvmName("Maths")
      package maths

      import kotlin.math.abs

      fun distance(left: Int, right: Int) = abs(left - right)
    SOLUTION
      fun distance(left: Int, right: Int) = abs(left - right)
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package leap

      fun add(left: Int, right: Int) = left + right
    SOLUTION
      fun add(left: Int, right: Int) = left + right
    SNIPPET
  end

  def test_lasagna_times
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @file:JvmName("Lasagna")
      package lasagna

      import kotlin.math.abs
      import java.time.*

      /**
       * Lasagna cooking times.
       * @property layers the number of layers
       */
      class Lasagna(val layers: Int) {
          // Minutes in the oven
          fun expectedMinutes() = 40 /* fixed */

          fun remainingMinutes(elapsed: Int) = abs(expectedMinutes() - elapsed) // time left
      }
    SOLUTION
      class Lasagna(val layers: Int) {
          fun expectedMinutes() = 40

          fun remainingMinutes(elapsed: Int) = abs(expectedMinutes() - elapsed)
      }
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package leap

      /* Leap years.
      /* nested */
      still a comment */



      @JvmStatic
      fun isLeapYear(year: Int): Boolean {
          val url = "https://exercism.org" // the site
          val note = "/* not a comment */"
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }
    SOLUTION
      @JvmStatic
      fun isLeapYear(year: Int): Boolean {
          val url = "https://exercism.org"
          val note = "/* not a comment */"
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }
    SNIPPET
  end

  def test_totals
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // A bank account
      import kotlin.math.max

      /**
       * Totals.
       */
      fun total(items: List<Int>): Int {
          // Start at zero
          var sum = 0 // running total
          for (item in items) {
              sum += max(item, 0)
          }
          return sum
      }

      fun average(items: List<Int>) = total(items) / max(items.size, 1) /* never zero */
    SOLUTION
      fun total(items: List<Int>): Int {
          var sum = 0
          for (item in items) {
              sum += max(item, 0)
          }
          return sum
      }

      fun average(items: List<Int>) = total(items) / max(items.size, 1)
    SNIPPET
  end
end
