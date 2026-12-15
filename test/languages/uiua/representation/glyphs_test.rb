require "test_helper"

class UiuaRepresentationGlyphsTest < RosettaTest
  track "uiua"

  def test_keeps_names_of_primitives_with_no_glyph
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Now ← datetime
    SOLUTION
      Now ← ⇌
    DIFFERENT
  end

  def test_keeps_starts_of_names_that_fit_two_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Test ← gre
    SOLUTION
      Test ← >
    DIFFERENT
  end

  def test_keeps_two_letter_starts_of_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Test ← ro
    SOLUTION
      Test ← ↻
    DIFFERENT
  end

  def test_treats_arrow_tilde_as_a_private_arrow
    assert_same_representation <<~SOLUTION, <<~SAME
      Double ←~ ×2
    SOLUTION
      Double ↚ ×2
    SAME
  end

  def test_treats_ascii_divide_as_the_glyph
    assert_same_representation <<~SOLUTION, <<~SAME
      Half ← %2
    SOLUTION
      Half ← ÷2
    SAME
  end

  def test_treats_ascii_multiply_as_the_glyph
    assert_same_representation <<~SOLUTION, <<~SAME
      Double ← *2
    SOLUTION
      Double ← ×2
    SAME
  end

  def test_treats_equals_as_a_binding_arrow
    assert_same_representation <<~SOLUTION, <<~SAME
      Double = ×2
    SOLUTION
      Double ← ×2
    SAME
  end

  def test_treats_equals_tilde_as_a_private_arrow
    assert_same_representation <<~SOLUTION, <<~SAME
      Double =~ ×2
    SOLUTION
      Double ↚ ×2
    SAME
  end

  def test_treats_names_as_glyphs
    assert_same_representation <<~SOLUTION, <<~SAME
      Flip ← reverse
    SOLUTION
      Flip ← ⇌
    SAME
  end

  def test_treats_short_names_as_glyphs
    assert_same_representation <<~SOLUTION, <<~SAME
      Test ← ne
    SOLUTION
      Test ← ≠
    SAME
  end

  def test_treats_the_start_of_a_name_as_the_glyph
    assert_same_representation <<~SOLUTION, <<~SAME
      Flip ← rev
    SOLUTION
      Flip ← ⇌
    SAME
  end
end
