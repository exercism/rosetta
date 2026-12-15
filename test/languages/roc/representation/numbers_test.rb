require "test_helper"

class RocRepresentationNumbersTest < RosettaTest
  track "roc"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0b11
    SOLUTION
      count = 3
    SAME
  end

  def test_ignores_brackets_around_negative_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = (-5)
    SOLUTION
      count = -5
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1_000
    SOLUTION
      count = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      price = 1e3
    SOLUTION
      price = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0x1F
    SOLUTION
      count = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0o17
    SOLUTION
      count = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      price = 1.50
    SOLUTION
      price = 1.5
    SAME
  end

  def test_keeps_fractions_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1
    SOLUTION
      count = 1.0
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1
    SOLUTION
      count = 2
    DIFFERENT
  end

  def test_keeps_typed_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 5
    SOLUTION
      count = 5.U8
    DIFFERENT
  end
end
