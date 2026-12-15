require "test_helper"

class SwiftRepresentationNumbersTest < RosettaTest
  track "swift"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 0b11
    SOLUTION
      let total = 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 1_000
    SOLUTION
      let total = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 1e3
    SOLUTION
      let total = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 0x1F
    SOLUTION
      let total = 31
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 010
    SOLUTION
      let total = 10
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 0o17
    SOLUTION
      let total = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = 1.50
    SOLUTION
      let total = 1.5
    SAME
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total = 1
    SOLUTION
      let total = 1.0
    DIFFERENT
  end
end
