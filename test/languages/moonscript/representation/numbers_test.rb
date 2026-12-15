require "test_helper"

class MoonscriptRepresentationNumbersTest < RosettaTest
  track "moonscript"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      total = .5
    SOLUTION
      total = 0.5
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1e3
    SOLUTION
      total = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 0x1F
    SOLUTION
      total = 31
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      total = 1.50
    SOLUTION
      total = 1.5
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = 1.0
    SOLUTION
      total = 1
    DIFFERENT
  end
end
