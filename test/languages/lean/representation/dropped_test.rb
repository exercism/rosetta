require "test_helper"

class LeanRepresentationDroppedTest < RosettaTest
  track "lean"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /- Adds one -/
      def increment (count : Nat) : Nat := count + 1
    SOLUTION
      def increment (count : Nat) : Nat := count + 1
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Adds one
      def increment (count : Nat) : Nat := count + 1
    SOLUTION
      def increment (count : Nat) : Nat := count + 1
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /-- Adds one -/
      def increment (count : Nat) : Nat := count + 1
    SOLUTION
      def increment (count : Nat) : Nat := count + 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Std

      def greet (name : String) : String := name
    SOLUTION
      def greet (name : String) : String := name
    SAME
  end

  def test_drops_opens_with_names
    assert_same_representation <<~SOLUTION, <<~SAME
      open Std (HashMap)

      def greet (name : String) : String := name
    SOLUTION
      def greet (name : String) : String := name
    SAME
  end

  def test_drops_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      open Nat

      def greet (name : String) : String := name
    SOLUTION
      def greet (name : String) : String := name
    SAME
  end
end
