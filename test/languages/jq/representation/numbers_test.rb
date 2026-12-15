require "test_helper"

class JqRepresentationNumbersTest < RosettaTest
  track "jq"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      . + .8
    SOLUTION
      . + 0.8
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      . + 1e3
    SOLUTION
      . + 1000.0
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      . + 1.50
    SOLUTION
      . + 1.5
    SAME
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      . + 1
    SOLUTION
      . + 1.0
    DIFFERENT
  end
end
