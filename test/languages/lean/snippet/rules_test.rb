require "test_helper"

class LeanSnippetRulesTest < RosettaTest
  track "lean"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace Leap

      -- A comment
      def add := (

      end Leap
    SOLUTION
      namespace Leap

      -- A comment
      def add := (

      end Leap
    SNIPPET
  end

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def left : Nat := 1

      -- Next

      def right : Nat := 2
    SOLUTION
      def left : Nat := 1

      def right : Nat := 2
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def tag : String := "--1"
    SOLUTION
      def tag : String := "--1"
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def limit : Nat := 10

      open Nat in
      def small (count : Nat) : Bool := count < limit
    SOLUTION
      def limit : Nat := 10

      open Nat in
      def small (count : Nat) : Bool := count < limit
    SNIPPET
  end

  def test_keeps_sections_and_their_ends
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace Leap

      section Helpers
      def twice (count : Nat) : Nat := count * 2
      end Helpers

      def four : Nat := twice 2

      end Leap
    SOLUTION
      section Helpers
      def twice (count : Nat) : Nat := count * 2
      end Helpers

      def four : Nat := twice 2
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /- Adds two numbers -/
      def add (left right : Nat) : Nat := left + right
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def add (left right : Nat) : Nat := left + right -- Adds two numbers
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      def add (left right : Nat) : Nat := left + right
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /-- Adds two numbers -/
      def add (left right : Nat) : Nat := left + right
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Std

      def add (left right : Nat) : Nat := left + right
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_skips_namespace_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace Leap

      def add (left right : Nat) : Nat := left + right

      end Leap
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_skips_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      open Nat

      def add (left right : Nat) : Nat := left + right
    SOLUTION
      def add (left right : Nat) : Nat := left + right
    SNIPPET
  end

  def test_leap_with_imports_a_namespace_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Std
      open Nat

      namespace Leap

      /-- Is it a leap year? -/
      def isLeap (year : Nat) : Bool := -- the rule
        year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)

      end Leap
    SOLUTION
      def isLeap (year : Nat) : Bool :=
        year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
    SNIPPET
  end

  def test_greeter_with_dashes_in_a_string
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace Greeter

      /- Says hello -/
      def greet (name : String) : String := "Hello, --" ++ name -- keeps the dashes in the string



      /-- Says it twice. -/
      def twice (name : String) : String := greet name ++ greet name

      end Greeter
    SOLUTION
      def greet (name : String) : String := "Hello, --" ++ name

      def twice (name : String) : String := greet name ++ greet name
    SNIPPET
  end

  def test_counting_with_a_section_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Std
      open Std (HashMap)
      namespace Counting

      section Helpers
      -- Adds one
      def inc (count : Nat) : Nat := count + 1
      end Helpers

      def two : Nat := inc (inc 0)

      end Counting
    SOLUTION
      section Helpers
      def inc (count : Nat) : Nat := count + 1
      end Helpers

      def two : Nat := inc (inc 0)
    SNIPPET
  end
end
