require "test_helper"

class WrenSnippetRulesTest < RosettaTest
  track "wren"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      var left = 1



      var right = 2
    SOLUTION
      var left = 1

      var right = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      var url = "https://exercism.org // home"
    SOLUTION
      var url = "https://exercism.org // home"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Maths {
        static add(left, right) { left + right }
      }

      import "random" for Random
    SOLUTION
      class Maths {
        static add(left, right) { left + right }
      }

      import "random" for Random
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      class Maths {
        static add(left, right) { left + right }
      }
    SOLUTION
      class Maths {
        static add(left, right) { left + right }
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Maths {
        static add(left, right) { left + right } // The sum
      }
    SOLUTION
      class Maths {
        static add(left, right) { left + right }
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      class Maths {
        static add(left, right) { left + right }
      }
    SOLUTION
      class Maths {
        static add(left, right) { left + right }
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "random" for Random
      import "meta"

      class Maths {
        static add(left, right) { left + right }
      }
    SOLUTION
      class Maths {
        static add(left, right) { left + right }
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      var count = 1

    SOLUTION
      var count = 1
    SNIPPET
  end

  def test_leap_year_with_imports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "random" for Random
      import "meta"

      // Leap years
      /* Divisible by 4,
         /* nested */ except centuries */



      class Year {
        // the rule
        static leap(year) { year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) } // done
      }
    SOLUTION
      class Year {
        static leap(year) { year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) }
      }
    SNIPPET
  end

  def test_greeter_with_slashes_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      class Greeter {
        static greet(name) {
          var text = "Hello, // %(name)" // the slashes in the string stay
          return text
        }
      }

      import "random" for Random
    SOLUTION
      class Greeter {
        static greet(name) {
          var text = "Hello, // %(name)"
          return text
        }
      }

      import "random" for Random
    SNIPPET
  end

  def test_counter_with_blank_lines_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET


      import "meta"

      // A counter
      class Counter {
        construct new() { _count = 0 } // starts at zero

        /* adds one */
        increment() { _count = _count + 1 }
      }


    SOLUTION
      class Counter {
        construct new() { _count = 0 }

        increment() { _count = _count + 1 }
      }
    SNIPPET
  end
end
