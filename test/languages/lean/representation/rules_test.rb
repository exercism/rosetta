require "test_helper"

class LeanRepresentationRulesTest < RosettaTest
  track "lean"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      def count := (
    SOLUTION
  end

  def test_ignores_blocks_on_their_own_line
    assert_same_representation <<~SOLUTION, <<~SAME
      def count : Nat :=
        1
    SOLUTION
      def count : Nat := 1
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      def total (count : Nat) : Nat := double (count)
    SOLUTION
      def total (count : Nat) : Nat := double count
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      def both (left right : Nat) : Bool := (left % 4 == 0) && (right % 4 == 0)
    SOLUTION
      def both (left right : Nat) : Bool := left % 4 == 0 && right % 4 == 0
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      def total (left right : Nat) : Nat := double ((left + right))
    SOLUTION
      def total (left right : Nat) : Nat := double (left + right)
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      def add (left right : Nat) : Nat :=
        left + right
    SOLUTION
      def add   (left right : Nat)   : Nat := left+right
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      def run : IO Unit := do
        let count := 1; IO.println count
    SOLUTION
      def run : IO Unit := do
        let count := 1
        IO.println count
    SAME
  end

  def test_ignores_the_ends_at_the_end_of_the_file
    assert_same_representation <<~SOLUTION, <<~SAME
      namespace Leap
      def count : Nat := 1
      end Leap
    SOLUTION
      namespace Leap
      def count : Nat := 1
    SAME
  end

  def test_ignores_where_after_inductive
    assert_same_representation <<~SOLUTION, <<~SAME
      inductive Color where
        | red
        | green
    SOLUTION
      inductive Color
        | red
        | green
    SAME
  end

  def test_keeps_antiquotations_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      syntax "double " term : term
      macro_rules
        | `(double $x) => `($x + $x)
    SOLUTION
      syntax "double " term : term
      macro_rules
        | `(double $x) => `(x + $x)
    DIFFERENT
  end

  def test_keeps_brackets_around_calls_as_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total (count : Nat) : Nat := double (twice count)
    SOLUTION
      def total (count : Nat) : Nat := double twice count
    DIFFERENT
  end

  def test_keeps_brackets_around_dot_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def increment (items : List Nat) : List Nat := items.map (· + 1)
    SOLUTION
      def increment (items : List Nat) : List Nat := items.map ((·) + 1)
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total (left right count : Nat) : Nat := (left + right) * count
    SOLUTION
      def total (left right count : Nat) : Nat := left + right * count
    DIFFERENT
  end

  def test_keeps_let_arrows_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def run : IO Unit := do
        let count ← pure 1
        IO.println count
    SOLUTION
      def run : IO Unit := do
        let count := pure 1
        IO.println count
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def next (count : Nat) : Nat := count + 1
    SOLUTION
      def next (count : Nat) : Nat := count - 1
    DIFFERENT
  end

  def test_keeps_the_ends_in_the_middle_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      namespace Leap
      def count : Nat := 1
      end Leap
      def total : Nat := 2
    SOLUTION
      namespace Leap
      def count : Nat := 1
      def total : Nat := 2
    DIFFERENT
  end
end
