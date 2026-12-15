require "test_helper"

class FSharpRepresentationBracketsTest < RosettaTest
  track "fsharp"

  def test_ignores_brackets_around_a_single_argument
    assert_same_representation <<~SOLUTION, <<~SAME
      let shout name = greet(name)
    SOLUTION
      let shout name = greet name
    SAME
  end

  def test_ignores_brackets_around_each_argument
    assert_same_representation <<~SOLUTION, <<~SAME
      let shout left right = greet (left)(right)
    SOLUTION
      let shout left right = greet left right
    SAME
  end

  def test_ignores_brackets_around_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      let pair = (1, 2)
    SOLUTION
      let pair = 1, 2
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let total left right = (left * right) + 1
    SOLUTION
      let total left right = left * right + 1
    SAME
  end

  def test_ignores_spaces_before_method_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      let later (birthday: DateTime) =
          birthday.Add (TimeSpan.FromSeconds (1000.0))
    SOLUTION
      let later (birthday: DateTime) =
          birthday.Add(TimeSpan.FromSeconds(1000.0))
    SAME
  end

  def test_keeps_a_call_inside_an_argument_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let shout left right = greet (left right)
    SOLUTION
      let shout left right = greet left right
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total left right = left - (right - 1)
    SOLUTION
      let total left right = left - right - 1
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total left right = (left + right) * 2
    SOLUTION
      let total left right = left + right * 2
    DIFFERENT
  end
end
