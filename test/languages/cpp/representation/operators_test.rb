require "test_helper"

class CppRepresentationOperatorsTest < RosettaTest
  track "cpp"

  def test_ignores_operator_words_in_assignments
    assert_same_representation <<~SOLUTION, <<~SAME
      void flip(int flags, int mask) { flags xor_eq mask; flags or_eq mask; }
    SOLUTION
      void flip(int flags, int mask) { flags ^= mask; flags |= mask; }
    SAME
  end

  def test_ignores_operator_words
    assert_same_representation <<~SOLUTION, <<~SAME
      bool allowed(bool left, bool right) { return left and not right or left; }
    SOLUTION
      bool allowed(bool left, bool right) { return left && !right || left; }
    SAME
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      bool allowed(bool left, bool right) { return left and right; }
    SOLUTION
      bool allowed(bool left, bool right) { return left or right; }
    DIFFERENT
  end

  def test_keeps_operator_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct Counter { int operator()(int step); };
    SOLUTION
      struct Counter { int operator[](int step); };
    DIFFERENT
  end

  def test_keeps_operator_new_apart_from_operator_delete
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct Counter { void* operator new(size_t size); };
    SOLUTION
      struct Counter { void* operator delete(size_t size); };
    DIFFERENT
  end
end
