require "test_helper"

class LeanTest < RosettaTest
  track "lean"

  def test_names_inside_a_tactic_are_renamed
    assert_same_representation "def helper (n : Nat) : Nat := n + 1\ntheorem t : helper 1 = 2 := by simp [helper]\n",
      "def inc (n : Nat) : Nat := n + 1\ntheorem t : inc 1 = 2 := by simp [inc]\n"
  end

  def test_names_from_outside_a_tactic_are_kept
    refute_same_representation "theorem t : 1 + 1 = 2 := by simp\n", "theorem t : 1 + 1 = 2 := by omega\n"
    refute_same_representation "theorem t : 1 + 1 = 2 := by simp [Nat.add]\n",
      "theorem t : 1 + 1 = 2 := by simp [Nat.mul]\n"
  end

  def test_spaces_inside_a_tactic_make_no_difference
    assert_tree_representation "theorem t (a : Nat) : a + 0 = a := by simp [ Nat.add_zero ]\n"
    assert_same_representation "theorem t (a : Nat) : a + 0 = a := by simp [ Nat.add_zero ]\n",
      "theorem t (a : Nat) : a + 0 = a := by simp [Nat.add_zero]\n"
  end

  def test_line_breaks_inside_a_tactic_keep_their_indentation
    refute_same_representation "theorem t : True := by\n  first\n  | trivial\n  | simp\n",
      "theorem t : True := by\n  first\n  | trivial\n    | simp\n"
  end

  def test_indenting_a_whole_proof_makes_no_difference
    proof = "theorem t (xs : List Nat) : xs.reverse.reverse = xs := by\n  induction xs with\n  | nil => rfl\n  " \
            "| cons x xs ih =>\n    simp\n"
    assert_same_representation "namespace A\n#{proof}end A\n", "namespace A\n#{proof.gsub(/^/, '  ')}end A\n"
  end

  def test_names_bound_by_a_quotation_pattern_are_renamed
    assert_same_representation "syntax \"double \" term : term\nmacro_rules\n  | `(double $x) => `($x + $x)\n",
      "syntax \"double \" term : term\nmacro_rules\n  | `(double $y) => `($y + $y)\n"
  end

  def test_an_antiquotation_and_a_name_stay_apart
    refute_same_representation "syntax \"double \" term : term\nmacro_rules\n  | `(double $x) => `($x + $x)\n",
      "syntax \"double \" term : term\nmacro_rules\n  | `(double $x) => `(x + $x)\n"
  end

  def test_strings_and_characters_inside_a_tactic_stay_apart
    refute_same_representation "def f : Char := by exact \"a\".front\n", "def f : Char := by exact 'a'\n"
    refute_same_representation "def f : String := by exact \"a\"\n", "def f : String := by exact \"b\"\n"
  end

  private
  def assert_tree_representation(code)
    assert represent(code).representation.start_with?("("), "Expected the solution to parse"
  end
end
