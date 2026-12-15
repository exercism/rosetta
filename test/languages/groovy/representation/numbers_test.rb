require "test_helper"

class GroovyRepresentationNumbersTest < RosettaTest
  track "groovy"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 0b11
    SOLUTION
      def total = 3
    SAME
  end

  def test_ignores_case_of_number_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = [1l, 2g, 1.5F, 2D]
    SOLUTION
      def total = [1L, 2G, 1.5f, 2.0d]
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1_000
    SOLUTION
      def total = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1e3
    SOLUTION
      def total = 1000.0
    SAME
  end

  def test_ignores_g_on_decimals
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1.5G
    SOLUTION
      def total = 1.5
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 0x10L
    SOLUTION
      def total = 16L
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 0x1F
    SOLUTION
      def total = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 017
    SOLUTION
      def total = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = 1.50
    SOLUTION
      def total = 1.5
    SAME
  end

  def test_keeps_big_integer_apart_from_int
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = 1
    SOLUTION
      def total = 1G
    DIFFERENT
  end

  def test_keeps_decimals_apart_from_doubles
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = 1.0
    SOLUTION
      def total = 1.0d
    DIFFERENT
  end

  def test_keeps_decimals_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = 1.0
    SOLUTION
      def total = 1.0f
    DIFFERENT
  end

  def test_keeps_long_apart_from_int
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total = 1
    SOLUTION
      def total = 1L
    DIFFERENT
  end
end
