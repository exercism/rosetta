require "test_helper"

class RescriptRepresentationBracketsTest < RosettaTest
  track "rescript"

  def test_ignores_brackets_around_one_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      let next = count => count + 1
    SOLUTION
      let next = (count) => count + 1
    SAME
  end

  def test_ignores_brackets_around_switch_values
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe = count => switch (count) { | _ => 1 }
    SOLUTION
      let describe = count => switch count { | _ => 1 }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = (left, right, count) => (left + right) * count
    SOLUTION
      let total = (left, right, count) => ((left + right)) * count
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let minus = (left, middle, right) => left - (middle - right)
    SOLUTION
      let minus = (left, middle, right) => left - middle - right
    DIFFERENT
  end
end
