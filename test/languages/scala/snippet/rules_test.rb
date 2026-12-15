require "test_helper"

class ScalaSnippetRulesTest < RosettaTest
  track "scala"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        def add(left: Int, right: Int): Int = left + right

        // The double

        def double(count: Int): Int = count * 2
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right

        def double(count: Int): Int = count * 2
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        def add(left: Int, right: Int): Int = left + right



        def double(count: Int): Int = count * 2
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right

        def double(count: Int): Int = count * 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        val note = "// not a comment, and /* neither is this */"
    SOLUTION
      object Maths:
        val note = "// not a comment, and /* neither is this */"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        import scala.math.abs
        def distance(left: Int, right: Int): Int = abs(left - right)
    SOLUTION
      object Maths:
        import scala.math.abs
        def distance(left: Int, right: Int): Int = abs(left - right)
    SNIPPET
  end

  def test_keeps_package_with_body
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package maths {
        object Maths {
          def add(left: Int, right: Int): Int = left + right
        }
      }
    SOLUTION
      package maths {
        object Maths {
          def add(left: Int, right: Int): Int = left + right
        }
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        /* The sum */
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        def add(left: Int, right: Int): Int = left + right // The sum
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      object Maths:
        // The sum
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      object Maths:
        /** Adds two numbers. */
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_removes_nested_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Maths.
      /* nested */
      still a comment */
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import scala.math.abs
      import java.time.{DayOfWeek, LocalDate}

      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_skips_package_then_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package maths

      import scala.math.abs

      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package maths

      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      object Maths:
        def add(left: Int, right: Int): Int = left + right


    SOLUTION
      object Maths:
        def add(left: Int, right: Int): Int = left + right
    SNIPPET
  end

  def test_skips_package_and_imports_and_removes_comments_in_an_object
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package bank

      import scala.math.abs

      /** Tracks one account. */
      object Account {
        // The starting balance
        val opening = 100 /* pounds */


        // Returns how far two balances are apart
        def distance(left: Int, right: Int): Int = abs(left - right)
      }
    SOLUTION
      object Account {
        val opening = 100

        def distance(left: Int, right: Int): Int = abs(left - right)
      }
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_around_methods
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      object Greeting:
        /* The note, with markers that are not comments */
        val note = "// see /* below */"

        def greet(name: String): String = // say hello
          s"Hello, $name!"


        def shout(name: String): String = greet(name).toUpperCase
    SOLUTION
      object Greeting:
        val note = "// see /* below */"

        def greet(name: String): String =
          s"Hello, $name!"

        def shout(name: String): String = greet(name).toUpperCase
    SNIPPET
  end

  def test_skips_an_import_and_removes_doc_and_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import java.time.LocalDate

      /* Adds days */
      object Calendar:
        // How far ahead to look
        def later(date: LocalDate, days: Int): LocalDate = date.plusDays(days)

        /** Counts weekends. */
        def weekends(dates: List[LocalDate]): Int =
          dates.count(d => d.getDayOfWeek.getValue > 5) // Saturday and Sunday
    SOLUTION
      object Calendar:
        def later(date: LocalDate, days: Int): LocalDate = date.plusDays(days)

        def weekends(dates: List[LocalDate]): Int =
          dates.count(d => d.getDayOfWeek.getValue > 5)
    SNIPPET
  end
end
