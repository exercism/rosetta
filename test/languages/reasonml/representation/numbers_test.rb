require "test_helper"

class ReasonmlRepresentationNumbersTest < RosettaTest
  track "reasonml"

  def test_ignores_a_missing_zero_after_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1.;
    SOLUTION
      let ratio = 1.0;
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0b11;
    SOLUTION
      let limit = 3;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 1_000;
    SOLUTION
      let limit = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1e3;
    SOLUTION
      let ratio = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0x1F;
    SOLUTION
      let limit = 31;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let limit = 0o17;
    SOLUTION
      let limit = 15;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1.50;
    SOLUTION
      let ratio = 1.5;
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let limit = 1;
    SOLUTION
      let limit = 1.0;
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let limit = 1L;
    SOLUTION
      let limit = 1;
    DIFFERENT
  end
end
