require "test_helper"

class UiuaRepresentationNumbersTest < RosettaTest
  track "uiua"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Limit ← 1.0
    SOLUTION
      Limit ← 1
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      Limit ← 1e9
    SOLUTION
      Limit ← 1000000000
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      Limit ← 1.50
    SOLUTION
      Limit ← 1.5
    SAME
  end

  def test_keeps_fractions_apart_from_decimals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Half ← 1/2
    SOLUTION
      Half ← 0.5
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Limit ← ¯3
    SOLUTION
      Limit ← 3
    DIFFERENT
  end

  def test_keeps_subscripts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Add ← +₂
    SOLUTION
      Add ← +₃
    DIFFERENT
  end

  def test_reads_negative_subscripts_written_with_underscores
    assert_same_representation <<~SOLUTION, <<~SAME
      Add ← +__¯1
    SOLUTION
      Add ← +₋₁
    SAME
  end

  def test_reads_subscripts_written_with_underscores
    assert_same_representation <<~SOLUTION, <<~SAME
      Add ← +__2
    SOLUTION
      Add ← +₂
    SAME
  end

  def test_treats_ascii_minus_as_the_glyph
    assert_same_representation <<~SOLUTION, <<~SAME
      Flip ← `
    SOLUTION
      Flip ← ¯
    SAME
  end

  def test_treats_backtick_as_a_minus_sign
    assert_same_representation <<~SOLUTION, <<~SAME
      Limit ← `3
    SOLUTION
      Limit ← ¯3
    SAME
  end

  def test_treats_constant_names_as_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Half ← pi
    SOLUTION
      Half ← π
    SAME
  end
end
