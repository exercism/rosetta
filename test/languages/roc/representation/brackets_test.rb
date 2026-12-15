require "test_helper"

class RocRepresentationBracketsTest < RosettaTest
  track "roc"

  def test_ignores_brackets_around_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      increment = |count| (count + 1)
    SOLUTION
      increment = |count| count + 1
    SAME
  end

  def test_ignores_brackets_around_whole_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (left * right)
    SOLUTION
      total = left * right
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = double((count))
    SOLUTION
      total = double(count)
    SAME
  end

  def test_keeps_brackets_around_negation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (-count) ^ 2
    SOLUTION
      total = -count ^ 2
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (left + right) * count
    SOLUTION
      total = left + right * count
    DIFFERENT
  end
end
