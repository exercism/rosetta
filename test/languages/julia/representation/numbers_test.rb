require "test_helper"

class JuliaRepresentationNumbersTest < RosettaTest
  track "julia"

  def test_ignores_a_missing_zero_after_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      size = 1.
    SOLUTION
      size = 1.0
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
      size = 1e3
    SOLUTION
      size = 1000.0
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 007
    SOLUTION
      count = 7
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      price = 1.50
    SOLUTION
      price = 1.5
    SAME
  end

  def test_keeps_a_number_before_a_name_in_division
    solution = <<~SOLUTION
      half = 1 / 2count
    SOLUTION
    assert_same_representation solution, <<~SAME
      half = 1 / (2 * count)
    SAME
    refute_same_representation solution, <<~DIFFERENT
      half = 1 / 2 * count
    DIFFERENT
  end

  def test_keeps_float_32_apart_from_float_64
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      price = 1.5f0
    SOLUTION
      price = 1.5
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1.0
    SOLUTION
      count = 1
    DIFFERENT
  end

  def test_keeps_hexadecimal_apart_from_decimal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      mask = 0x1F
    SOLUTION
      mask = 31
    DIFFERENT
  end

  def test_keeps_hexadecimal_digit_counts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      mask = 0x01
    SOLUTION
      mask = 0x1
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1000
    SOLUTION
      count = 100
    DIFFERENT
  end

  def test_treats_a_number_before_a_name_as_multiplication
    assert_same_representation <<~SOLUTION, <<~SAME
      double = 2count
    SOLUTION
      double = 2 * count
    SAME
  end
end
