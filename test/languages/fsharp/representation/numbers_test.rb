require "test_helper"

class FSharpRepresentationNumbersTest < RosettaTest
  track "fsharp"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0b11
    SOLUTION
      let limit = 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 1_000
    SOLUTION
      let limit = 1000
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0x1F
    SOLUTION
      let limit = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0o17
    SOLUTION
      let limit = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let rate = 1.50
    SOLUTION
      let rate = 1.5
    SAME
  end

  def test_keeps_decimal_suffixes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let price = 1.0m
    SOLUTION
      let price = 1.0
    DIFFERENT
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let ratio = 1.0f
    SOLUTION
      let ratio = 1.0
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1
    SOLUTION
      let count = 1.0
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 10L
    SOLUTION
      let count = 10
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1
    SOLUTION
      let count = 2
    DIFFERENT
  end
end
