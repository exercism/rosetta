require "test_helper"

class RescriptRepresentationNumbersTest < RosettaTest
  track "rescript"

  def test_ignores_a_missing_zero_after_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1.
    SOLUTION
      let ratio = 1.0
    SAME
  end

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

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1e3
    SOLUTION
      let ratio = 1000.0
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
      let ratio = 1.50
    SOLUTION
      let ratio = 1.5
    SAME
  end

  def test_keeps_big_integers_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let limit = 1n
    SOLUTION
      let limit = 1
    DIFFERENT
  end

  def test_keeps_float_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total = (left, right) => left + right
    SOLUTION
      let total = (left, right) => left +. right
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let limit = 1
    SOLUTION
      let limit = 1.0
    DIFFERENT
  end
end
