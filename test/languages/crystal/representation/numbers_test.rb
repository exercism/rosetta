require "test_helper"

class CrystalRepresentationNumbersTest < RosettaTest
  track "crystal"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0b11
    SOLUTION
      count = 3
    SAME
  end

  def test_ignores_default_float_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      ratio = 2.0_f64
    SOLUTION
      ratio = 2.0
    SAME
  end

  def test_ignores_default_integer_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1_i32
    SOLUTION
      count = 1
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

  def test_ignores_four_digit_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "a\u0041"
    SOLUTION
      text = "aA"
    SAME
  end

  def test_ignores_hex_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter = "\x41"
    SOLUTION
      letter = "A"
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 0x1F
    SOLUTION
      count = 31
    SAME
  end

  def test_ignores_large_integer_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 4400000000_i64
    SOLUTION
      count = 4400000000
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
      ratio = 1.50
    SOLUTION
      ratio = 1.5
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter = "\u{41}"
    SOLUTION
      letter = "A"
    SAME
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ratio = 1.0_f32
    SOLUTION
      ratio = 1.0
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ratio = 1
    SOLUTION
      ratio = 1.0
    DIFFERENT
  end

  def test_keeps_integer_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1_i64
    SOLUTION
      count = 1
    DIFFERENT
  end
end
