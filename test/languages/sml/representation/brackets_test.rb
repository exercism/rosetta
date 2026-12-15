require "test_helper"

class SMLRepresentationBracketsTest < RosettaTest
  track "sml"

  def test_ignores_brackets_around_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = (add left) right
    SOLUTION
      val total = add left right
    SAME
  end

  def test_ignores_brackets_around_op
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = foldl (op +) 0 items
    SOLUTION
      val total = foldl op+ 0 items
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      fun double count = count * 2
      val doubled = double (double 1)
    SOLUTION
      fun double (count) = count * 2
      val doubled = double ((double 1))
    SAME
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = left - (right - count)
    SOLUTION
      val total = left - right - count
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = (left + right) * count
    SOLUTION
      val total = left + right * count
    DIFFERENT
  end
end
