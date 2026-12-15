require "test_helper"

class HaskellRepresentationNumbersTest < RosettaTest
  track "haskell"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 3
    SOLUTION
      limit = 0b11
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1000
    SOLUTION
      limit = 1_000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1000.0
    SOLUTION
      limit = 1e3
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 31
    SOLUTION
      limit = 0x1F
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 15
    SOLUTION
      limit = 0o17
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1.5
    SOLUTION
      limit = 1.50
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit = 1
    SOLUTION
      limit = 1.0
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit = 1000
    SOLUTION
      limit = 100
    DIFFERENT
  end
end
