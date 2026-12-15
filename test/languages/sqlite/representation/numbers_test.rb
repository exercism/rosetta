require "test_helper"

class SqliteRepresentationNumbersTest < RosettaTest
  track "sqlite"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT .50;
    SOLUTION
      SELECT 0.5;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 1_000;
    SOLUTION
      SELECT 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 1e3;
    SOLUTION
      SELECT 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 0x1F;
    SOLUTION
      SELECT 31;
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 007;
    SOLUTION
      SELECT 7;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      SELECT 1.50;
    SOLUTION
      SELECT 1.5;
    SAME
  end

  def test_keeps_exponents_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT 1e3;
    SOLUTION
      SELECT 1000;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT 1;
    SOLUTION
      SELECT 1.0;
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT -5;
    SOLUTION
      SELECT 5;
    DIFFERENT
  end

  def test_keeps_strings_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SELECT '1';
    SOLUTION
      SELECT 1;
    DIFFERENT
  end
end
