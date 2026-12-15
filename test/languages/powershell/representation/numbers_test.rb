require "test_helper"

class PowershellRepresentationNumbersTest < RosettaTest
  track "powershell"

  def test_ignores_case_of_number_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      $size = 10L
    SOLUTION
      $size = 10l
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      $size = 1e3
    SOLUTION
      $size = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      $size = 0x1F
    SOLUTION
      $size = 31
    SAME
  end

  def test_ignores_trailing_zeros_in_decimals
    assert_same_representation <<~SOLUTION, <<~SAME
      $price = 1.50d
    SOLUTION
      $price = 1.5d
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      $price = 1.50
    SOLUTION
      $price = 1.5
    SAME
  end

  def test_keeps_decimals_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $price = 1.5
    SOLUTION
      $price = 1.5d
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $size = 1
    SOLUTION
      $size = 1.0
    DIFFERENT
  end

  def test_keeps_large_hexadecimal_numbers_apart_from_decimals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $size = 0xFFFFFFFF
    SOLUTION
      $size = 4294967295
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $size = 1
    SOLUTION
      $size = 2
    DIFFERENT
  end
end
