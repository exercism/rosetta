require "test_helper"

class NimRepresentationNumbersTest < RosettaTest
  track "nim"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 0b11
    SOLUTION
      let count = 3
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 1_000'i64
    SOLUTION
      let count = 1000'i64
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 1_000
    SOLUTION
      let count = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      let size = 1e3
    SOLUTION
      let size = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 0x1F
    SOLUTION
      let count = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 0o17
    SOLUTION
      let count = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let price = 1.50
    SOLUTION
      let price = 1.5
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1.0
    SOLUTION
      let count = 1
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1'i64
    SOLUTION
      let count = 1
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 1000
    SOLUTION
      let count = 100
    DIFFERENT
  end
end
