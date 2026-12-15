require "test_helper"

class GroovySnippetRulesTest < RosettaTest
  track "groovy"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def one = 1



      def two = 2
    SOLUTION
      def one = 1

      def two = 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def url = "https://exercism.org // home"
    SOLUTION
      def url = "https://exercism.org // home"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Leap {
      }

      import java.time.Year
    SOLUTION
      class Leap {
      }

      import java.time.Year
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      def add(left, right) {
          left + right
      }
    SOLUTION
      def add(left, right) {
          left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def add(left, right) {
          left + right // The sum
      }
    SOLUTION
      def add(left, right) {
          left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      def add(left, right) {
          left + right
      }
    SOLUTION
      def add(left, right) {
          left + right
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /**
       * Adds two numbers.
       */
      def add(left, right) {
          left + right
      }
    SOLUTION
      def add(left, right) {
          left + right
      }
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env groovy
      def add(left, right) {
          left + right
      }
    SOLUTION
      def add(left, right) {
          left + right
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import java.time.Year
      import static java.lang.Math.abs

      class Leap {
      }
    SOLUTION
      class Leap {
      }
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package leap

      class Leap {
      }
    SOLUTION
      class Leap {
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      def one = 1


    SOLUTION
      def one = 1
    SNIPPET
  end

  def test_skips_shebang_package_and_import_and_removes_comments_in_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env groovy
      package bank

      import java.time.Year

      /** Tracks one account. */
      class Account {
          // The balance
          int balance = 100 /* pounds */


          // How far two balances are apart
          int distance(int other) { Math.abs(balance - other) }
      }
    SOLUTION
      class Account {
          int balance = 100

          int distance(int other) { Math.abs(balance - other) }
      }
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_around_methods
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      def note = 'see // and /* here */'

      /* Says hello */
      def greet(String name) {
          // say hello
          "Hello, $name!" // done
      }



      /** Shouts a greeting. */
      def shout(String name) { greet(name).toUpperCase() }
    SOLUTION
      def note = 'see // and /* here */'

      def greet(String name) {
          "Hello, $name!"
      }

      def shout(String name) { greet(name).toUpperCase() }
    SNIPPET
  end

  def test_skips_imports_and_removes_doc_and_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import groovy.transform.Field
      import java.time.LocalDate

      /* Doubles a number */
      def twice(int count) {
          // multiply
          count * 2 // twice
      }

      /** Counts the weekend days. */
      def weekends(List<LocalDate> dates) { dates.count { it.dayOfWeek.value > 5 } }
    SOLUTION
      def twice(int count) {
          count * 2
      }

      def weekends(List<LocalDate> dates) { dates.count { it.dayOfWeek.value > 5 } }
    SNIPPET
  end
end
