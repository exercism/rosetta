require "test_helper"

class ElmRepresentationBracketsTest < RosettaTest
  track "elm"

  def test_ignores_brackets_around_a_call_in_an_operation
    assert_same_representation <<~SOLUTION, <<~SAME
      total count =
          (modBy 2 count) + 1
    SOLUTION
      total count =
          modBy 2 count + 1
    SAME
  end

  def test_ignores_brackets_around_whole_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      total count =
          (count + 1)
    SOLUTION
      total count =
          count + 1
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total count =
          (count)
    SOLUTION
      total count =
          count
    SAME
  end

  def test_ignores_repeated_brackets_around_a_sum
    assert_same_representation <<~SOLUTION, <<~SAME
      total left right =
          ((left + right)) * 2
    SOLUTION
      total left right =
          (left + right) * 2
    SAME
  end

  def test_ignores_repeated_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      total count =
          ((count))
    SOLUTION
      total count =
          count
    SAME
  end

  def test_keeps_brackets_around_a_sum
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total left right =
          (left + right) * 2
    SOLUTION
      total left right =
          left + right * 2
    DIFFERENT
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total count =
          double (increment count)
    SOLUTION
      total count =
          double increment count
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      remaining total used =
          total - (used - 1)
    SOLUTION
      remaining total used =
          total - used - 1
    DIFFERENT
  end
end
