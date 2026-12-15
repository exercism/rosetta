require "test_helper"

class DartSnippetRulesTest < RosettaTest
  track "dart"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) => left + right;

      // The twice

      int twice(int count) => count * 2;
    SOLUTION
      int add(int left, int right) => left + right;

      int twice(int count) => count * 2;
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) => left + right;



      int twice(int count) => count * 2;
    SOLUTION
      int add(int left, int right) => left + right;

      int twice(int count) => count * 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      String note = '// not a comment, and /* neither is this */';
    SOLUTION
      String note = '// not a comment, and /* neither is this */';
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) {
        /* The sum */
        return left + right;
      }
    SOLUTION
      int add(int left, int right) {
        return left + right;
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) => left + right; // The sum
    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      int add(int left, int right) {
        // The sum
        return left + right;
      }
    SOLUTION
      int add(int left, int right) {
        return left + right;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Adds two numbers.
      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_skips_exports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export 'src/maths.dart';

      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import 'dart:math';
      import 'dart:io' as io;

      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_skips_libraries
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library maths;

      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      int add(int left, int right) => left + right;


    SOLUTION
      int add(int left, int right) => left + right;
    SNIPPET
  end

  def test_skips_library_imports_and_exports_and_removes_comments_in_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library bank;

      import 'dart:math';
      export 'src/account.dart';

      /// Tracks one account.
      class Account {
        // The balance
        int balance = 100; /* pounds */


        // How far two balances are apart
        int distance(int other) => (balance - other).abs();
      }
    SOLUTION
      class Account {
        int balance = 100;

        int distance(int other) => (balance - other).abs();
      }
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_around_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      const note = 'see // and /* here */';

      /* Says hello */
      String greet(String name) {
        // say hello
        return 'Hello, $name!'; // done
      }



      /// Shouts a greeting.
      String shout(String name) => greet(name).toUpperCase();
    SOLUTION
      const note = 'see // and /* here */';

      String greet(String name) {
        return 'Hello, $name!';
      }

      String shout(String name) => greet(name).toUpperCase();
    SNIPPET
  end

  def test_skips_an_import_and_removes_doc_and_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import 'dart:math' as math;

      /// The area of a circle.
      double area(double radius) {
        // pi times r squared
        return math.pi * radius * radius;
      }

      /* Doubles a number */
      int twice(int count) => count * 2; // twice
    SOLUTION
      double area(double radius) {
        return math.pi * radius * radius;
      }

      int twice(int count) => count * 2;
    SNIPPET
  end
end
