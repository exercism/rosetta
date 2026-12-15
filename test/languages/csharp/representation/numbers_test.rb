require "test_helper"

class CSharpRepresentationNumbersTest < RosettaTest
  track "csharp"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0b11;
    SOLUTION
      var limit = 3;
    SAME
  end

  def test_ignores_case_of_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      var big = 1e7;
    SOLUTION
      var big = 1E7;
    SAME
  end

  def test_ignores_case_of_float_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      var ratio = 1.5F;
    SOLUTION
      var ratio = 1.5f;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1_000;
    SOLUTION
      var limit = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      var ratio = 1e3;
    SOLUTION
      var ratio = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0x1F;
    SOLUTION
      var limit = 31;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      var ratio = 1.50;
    SOLUTION
      var ratio = 1.5;
    SAME
  end

  def test_keeps_decimal_digits
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var price = 1.50m;
    SOLUTION
      var price = 1.5m;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var count = 1.0;
    SOLUTION
      var count = 1;
    DIFFERENT
  end

  def test_keeps_int32_apart_from_int
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public class Basket
      {
          private Int32 count;
      }
    SOLUTION
      public class Basket
      {
          private int count;
      }
    DIFFERENT
  end

  def test_keeps_suffixed_integers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var count = 1L;
    SOLUTION
      var count = 1;
    DIFFERENT
  end
end
