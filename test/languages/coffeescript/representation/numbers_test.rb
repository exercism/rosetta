require "test_helper"

class CoffeescriptRepresentationNumbersTest < RosettaTest
  track "coffeescript"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      total = .5
    SOLUTION
      total = 0.5
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 0b11
    SOLUTION
      total = 3
    SAME
  end

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1.0
    SOLUTION
      total = 1
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1_000
    SOLUTION
      total = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1e3
    SOLUTION
      total = 1000
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 0x1F
    SOLUTION
      total = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 0o17
    SOLUTION
      total = 15
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1.50
    SOLUTION
      total = 1.5
    SAME
  end
end
