require "test_helper"

class AwkRepresentationNumbersTest < RosettaTest
  track "awk"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1.0 }
    SOLUTION
      { x = 1 }
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1e3 }
    SOLUTION
      { x = 1000 }
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 0x1F }
    SOLUTION
      { x = 31 }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 011 }
    SOLUTION
      { x = 9 }
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1.50 }
    SOLUTION
      { x = 1.5 }
    SAME
  end

  def test_keeps_octal_numbers_apart_from_decimal_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = 011 }
    SOLUTION
      { x = 11 }
    DIFFERENT
  end
end
