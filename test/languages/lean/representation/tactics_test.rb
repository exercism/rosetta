require "test_helper"

class LeanRepresentationTacticsTest < RosettaTest
  track "lean"

  def test_ignores_indenting_a_whole_proof
    assert_same_representation <<~SOLUTION, <<~SAME
      namespace Leap
      theorem reverse_twice (items : List Nat) : items.reverse.reverse = items := by
        induction items with
        | nil => rfl
        | cons item rest done =>
          simp
      end Leap
    SOLUTION
      namespace Leap
        theorem reverse_twice (items : List Nat) : items.reverse.reverse = items := by
          induction items with
          | nil => rfl
          | cons item rest done =>
            simp
      end Leap
    SAME
  end

  def test_ignores_spaces_inside_tactics
    assert_same_representation <<~SOLUTION, <<~SAME
      theorem add_zero_same (count : Nat) : count + 0 = count := by simp [ Nat.add_zero ]
    SOLUTION
      theorem add_zero_same (count : Nat) : count + 0 = count := by simp [Nat.add_zero]
    SAME
  end

  def test_ignores_tactic_blocks_on_their_own_line
    assert_same_representation <<~SOLUTION, <<~SAME
      theorem sum : 1 + 1 = 2 := by
        omega
    SOLUTION
      theorem sum : 1 + 1 = 2 := by omega
    SAME
  end

  def test_keeps_tactics_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      theorem sum : 1 + 1 = 2 := by simp
    SOLUTION
      theorem sum : 1 + 1 = 2 := by omega
    DIFFERENT
  end

  def test_keeps_the_indentation_inside_tactics
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      theorem always : True := by
        first
        | trivial
        | simp
    SOLUTION
      theorem always : True := by
        first
        | trivial
          | simp
    DIFFERENT
  end
end
