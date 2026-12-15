require "test_helper"

class PythonRepresentationNumbersTest < RosettaTest
  track "python"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = .5
    SOLUTION
      rate = 0.5
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0b11
    SOLUTION
      limit = 3
    SAME
  end

  def test_ignores_case_of_the_imaginary_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      offset = 1.5J
    SOLUTION
      offset = 1.5j
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1_000
    SOLUTION
      limit = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1e3
    SOLUTION
      limit = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0x1F
    SOLUTION
      limit = 31
    SAME
  end

  def test_ignores_imaginary_numbers_without_a_point
    assert_same_representation <<~SOLUTION, <<~SAME
      offset = 2j
    SOLUTION
      offset = 2.0j
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0o17
    SOLUTION
      limit = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 1.50
    SOLUTION
      rate = 1.5
    SAME
  end

  def test_keeps_every_digit_of_decimals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      distance = 77555998125.445779
    SOLUTION
      distance = 77555998125.44579
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rate = 1
    SOLUTION
      rate = 1.0
    DIFFERENT
  end

  def test_keeps_hexadecimal_escapes_as_written
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = "\x41"
    SOLUTION
      text = "A"
    DIFFERENT
  end

  def test_keeps_imaginary_numbers_apart_from_real_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      offset = 1
    SOLUTION
      offset = 1j
    DIFFERENT
  end
end
