require "test_helper"

class UiuaRepresentationRulesTest < RosettaTest
  track "uiua"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      Total ← /+ (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds up the items
      Total ← /+ # The sum
    SOLUTION
      Total ← /+
    SAME
  end

  def test_drops_imports_of_a_file
    assert_same_representation <<~SOLUTION, <<~SAME
      Lib ~ "lib.ua"
      Total ← /+
    SOLUTION
      Total ← /+
    SAME
  end

  def test_drops_imports_of_items
    assert_same_representation <<~SOLUTION, <<~SAME
      ~ "lib.ua" ~ Double
      Total ← /+
    SOLUTION
      Total ← /+
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      Total   ←   /+


      Double ← ×2
    SOLUTION
      Total ← /+
      Double ← ×2
    SAME
  end

  def test_keeps_arrays_apart_from_boxes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Items ← [1 2 3]
    SOLUTION
      Items ← {1 2 3}
    DIFFERENT
  end

  def test_keeps_function_branches_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Pick ← (+|-)
    SOLUTION
      Pick ← (+-)
    DIFFERENT
  end

  def test_keeps_primitives_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total ← /+
    SOLUTION
      Total ← /×
    DIFFERENT
  end

  def test_keeps_private_bindings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Double ↚ ×2
    SOLUTION
      Double ← ×2
    DIFFERENT
  end

  def test_keeps_signatures_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total ← |2 +
    SOLUTION
      Total ← |1 +
    DIFFERENT
  end

  def test_keeps_strands_apart_from_arrays
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Items ← 1_2_3
    SOLUTION
      Items ← [1 2 3]
    DIFFERENT
  end

  def test_keeps_test_scopes_apart_from_other_code
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ---
      ⍤⤙≍ 1 1
      ---
    SOLUTION
      ⍤⤙≍ 1 1
    DIFFERENT
  end

  def test_keeps_the_order_of_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Test ← +-
    SOLUTION
      Test ← -+
    DIFFERENT
  end

  def test_drops_imports_with_a_name_and_items
    assert_same_representation <<~SOLUTION, <<~SAME
      Lib ~ "lib.ua" ~ Double
      Total ← /+
    SOLUTION
      Total ← /+
    SAME
  end
end
