require "test_helper"

class SwiftSnippetRulesTest < RosettaTest
  track "swift"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left: Int, right: Int) -> Int { left + right }

      // The twice

      func twice(count: Int) -> Int { count * 2 }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }

      func twice(count: Int) -> Int { count * 2 }
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left: Int, right: Int) -> Int { left + right }



      func twice(count: Int) -> Int { count * 2 }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }

      func twice(count: Int) -> Int { count * 2 }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      let note = "// not a comment, and /* neither is this */"
    SOLUTION
      let note = "// not a comment, and /* neither is this */"
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left: Int, right: Int) -> Int { left + right }

      import Foundation
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }

      import Foundation
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left: Int, right: Int) -> Int {
          /* The sum */
          return left + right
      }
    SOLUTION
      func add(left: Int, right: Int) -> Int {
          return left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      func add(left: Int, right: Int) -> Int { left + right } // The sum
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      func add(left: Int, right: Int) -> Int {
          // The sum
          return left + right
      }
    SOLUTION
      func add(left: Int, right: Int) -> Int {
          return left + right
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Adds two numbers.
      func add(left: Int, right: Int) -> Int { left + right }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SNIPPET
  end

  def test_removes_nested_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Maths.
      /* nested */
      still a comment */
      func add(left: Int, right: Int) -> Int { left + right }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Foundation
      import Dispatch

      func add(left: Int, right: Int) -> Int { left + right }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      func add(left: Int, right: Int) -> Int { left + right }


    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SNIPPET
  end

  def test_skips_an_import_and_removes_comments_in_a_struct
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Foundation

      /// Tracks one account.
      struct Account {
          // The balance
          var balance = 100 /* pounds */


          // How far two balances are apart
          func distance(to other: Int) -> Int { abs(balance - other) }
      }
    SOLUTION
      struct Account {
          var balance = 100

          func distance(to other: Int) -> Int { abs(balance - other) }
      }
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_around_functions
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      // Greets people
      let note = "see // and /* here */"

      /* Says hello */
      func greet(name: String) -> String {
          // say hello
          return "Hello, \(name)!" // done
      }



      /// Shouts a greeting.
      func shout(name: String) -> String { greet(name: name).uppercased() }
    SOLUTION
      let note = "see // and /* here */"

      func greet(name: String) -> String {
          return "Hello, \(name)!"
      }

      func shout(name: String) -> String { greet(name: name).uppercased() }
    SNIPPET
  end

  def test_skips_imports_and_removes_doc_and_nested_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Foundation
      import Dispatch

      /* Doubles a number, nesting /* a comment */ inside */
      func twice(count: Int) -> Int {
          // multiply
          return count * 2 // twice
      }

      /// The area of a circle.
      func area(radius: Double) -> Double { Double.pi * radius * radius }
    SOLUTION
      func twice(count: Int) -> Int {
          return count * 2
      }

      func area(radius: Double) -> Double { Double.pi * radius * radius }
    SNIPPET
  end
end
