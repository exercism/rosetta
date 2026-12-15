require "test_helper"

class RubyRepresentationNumbersTest < RosettaTest
  track "ruby"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0b11
    SOLUTION
      count = 3
    SAME
  end

  def test_ignores_decimal_prefixes
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0d10
    SOLUTION
      count = 10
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
      ratio = 1e3
    SOLUTION
      ratio = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0x1F
    SOLUTION
      count = 31
    SAME
  end

  def test_ignores_octal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0o37
    SOLUTION
      count = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 037
    SOLUTION
      count = 31
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      ratio = 1.50
    SOLUTION
      ratio = 1.5
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ratio = 1
    SOLUTION
      ratio = 1.0
    DIFFERENT
  end

  def test_keeps_octal_escapes_apart_from_escape_codes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "\e[0m"
    SOLUTION
      text = "\033[0m"
    DIFFERENT
  end

  def test_keeps_rationals_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ratio = 1r
    SOLUTION
      ratio = 1
    DIFFERENT
  end
end
