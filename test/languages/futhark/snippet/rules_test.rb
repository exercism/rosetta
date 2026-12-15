require "test_helper"

class FutharkSnippetRulesTest < RosettaTest
  track "futhark"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def greeting = "hello -- world"
    SOLUTION
      def greeting = "hello -- world"
    SNIPPET
  end

  def test_keeps_opens_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def one = 1

      open i32

      def double (number: i32) = number * 2
    SOLUTION
      def one = 1

      open i32

      def double (number: i32) = number * 2
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def add (left: i32) (right: i32): i32 =
        left + right -- the sum
    SOLUTION
      def add (left: i32) (right: i32): i32 =
        left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Adds two numbers
      def add (left: i32) (right: i32): i32 =
        -- the sum
        left + right
    SOLUTION
      def add (left: i32) (right: i32): i32 =
        left + right
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- | Adds two numbers.
      def add (left: i32) (right: i32): i32 =
        left + right
    SOLUTION
      def add (left: i32) (right: i32): i32 =
        left + right
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "lib/github.com/diku-dk/sorts/merge_sort"

      def sort_scores (scores: []i32) = merge_sort (<=) scores
    SOLUTION
      def sort_scores (scores: []i32) = merge_sort (<=) scores
    SNIPPET
  end

  def test_skips_opens
    assert_snippet <<~SOLUTION, <<~SNIPPET
      open i32

      def double (number: i32) = number * 2
    SOLUTION
      def double (number: i32) = number * 2
    SNIPPET
  end

  def test_sort_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "lib/github.com/diku-dk/sorts/merge_sort"
      open i32

      -- | Sorts the scores, highest last.
      -- Uses a merge sort.
      def sort_scores (scores: []i32) : []i32 =
        merge_sort (<=) scores -- the sort



      def total (scores: []i32) : i32 =
        -- add them up
        i32.sum scores
    SOLUTION
      def sort_scores (scores: []i32) : []i32 =
        merge_sort (<=) scores

      def total (scores: []i32) : i32 =
        i32.sum scores
    SNIPPET
  end

  def test_greeting_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -- Greetings

      def greeting = "hello -- world" -- a greeting

      open i32

      def double (number: i32) : i32 =
        number * 2 -- twice
    SOLUTION
      def greeting = "hello -- world"

      open i32

      def double (number: i32) : i32 =
        number * 2
    SNIPPET
  end
end
