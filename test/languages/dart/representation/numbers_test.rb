require "test_helper"

class DartRepresentationNumbersTest < RosettaTest
  track "dart"

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 1_000;
    SOLUTION
      int total = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      double total = 1e3;
    SOLUTION
      double total = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0x1F;
    SOLUTION
      int total = 31;
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 010;
    SOLUTION
      int total = 10;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      double total = 1.50;
    SOLUTION
      double total = 1.5;
    SAME
  end

  def test_keeps_doubles_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var total = 1;
    SOLUTION
      var total = 1.0;
    DIFFERENT
  end
end
