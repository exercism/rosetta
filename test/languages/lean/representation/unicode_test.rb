require "test_helper"

class LeanRepresentationUnicodeTest < RosettaTest
  track "lean"

  def test_ignores_strict_implicit_spellings
    assert_same_representation <<~SOLUTION, <<~SAME
      def first ⦃item : Type⦄ (items : List item) : Option item := items.head?
    SOLUTION
      def first {{item : Type}} (items : List item) : Option item := items.head?
    SAME
  end

  def test_ignores_the_spelling_of_dot_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      def increment (items : List Nat) : List Nat := items.map (· + 1)
    SOLUTION
      def increment (items : List Nat) : List Nat := items.map (. + 1)
    SAME
  end

  def test_ignores_unicode_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      def double : Nat -> Nat := fun count => count + count
    SOLUTION
      def double : Nat → Nat := fun count => count + count
    SAME
  end

  def test_ignores_unicode_binds
    assert_same_representation <<~SOLUTION, <<~SAME
      def run : IO Unit := do
        let count <- pure 1
        IO.println count
    SOLUTION
      def run : IO Unit := do
        let count ← pure 1
        IO.println count
    SAME
  end

  def test_ignores_unicode_exists
    assert_same_representation <<~SOLUTION, <<~SAME
      theorem some_number : exists n, n = 1 := ⟨1, rfl⟩
    SOLUTION
      theorem some_number : ∃ n, n = 1 := ⟨1, rfl⟩
    SAME
  end

  def test_ignores_unicode_fat_arrows
    assert_same_representation <<~SOLUTION, <<~SAME
      def double : Nat -> Nat := fun count => count + count
    SOLUTION
      def double : Nat -> Nat := fun count ↦ count + count
    SAME
  end

  def test_ignores_unicode_lambdas
    assert_same_representation <<~SOLUTION, <<~SAME
      def double : Nat -> Nat := fun count => count + count
    SOLUTION
      def double : Nat -> Nat := λ count => count + count
    SAME
  end

  def test_ignores_unicode_quantifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      theorem big : forall n, n >= 0 := fun n => Nat.zero_le n
    SOLUTION
      theorem big : ∀ n, n >= 0 := fun n => Nat.zero_le n
    SAME
  end
end
