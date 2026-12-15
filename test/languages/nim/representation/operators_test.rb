require "test_helper"

class NimRepresentationOperatorsTest < RosettaTest
  track "nim"

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total = left + right
    SOLUTION
      let total = left - right
    DIFFERENT
  end

  def test_keeps_prefix_and_infix_minus_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = -count
    SOLUTION
      let result = left - count
    DIFFERENT
  end

  def test_treats_not_as_a_call
    assert_same_representation <<~SOLUTION, <<~SAME
      let different = not (left == right)
    SOLUTION
      let different = `not`(`==`(left, right))
    SAME
  end

  def test_treats_operators_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = left + right
    SOLUTION
      let total = `+`(left, right)
    SAME
  end

  def test_treats_prefix_operators_as_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let flipped = -count
    SOLUTION
      let flipped = `-`(count)
    SAME
  end
end
