require "test_helper"

class ScalaRepresentationNumbersTest < RosettaTest
  track "scala"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0b11
    SOLUTION
      val total = 3
    SAME
  end

  def test_ignores_case_of_number_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 10l
    SOLUTION
      val total = 10L
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1_000L
    SOLUTION
      val total = 1000L
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1_000
    SOLUTION
      val total = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1e3
    SOLUTION
      val total = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0x10L
    SOLUTION
      val total = 16L
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 0x1F
    SOLUTION
      val total = 31
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = 1.50
    SOLUTION
      val total = 1.5
    SAME
  end

  def test_keeps_doubles_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1.0
    SOLUTION
      val total = 1
    DIFFERENT
  end

  def test_keeps_floats_apart_from_doubles
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1.0f
    SOLUTION
      val total = 1.0
    DIFFERENT
  end

  def test_keeps_longs_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = 1L
    SOLUTION
      val total = 1
    DIFFERENT
  end
end
