require "test_helper"

class FSharpRepresentationPrecedenceTest < RosettaTest
  track "fsharp"

  def test_groups_a_call_before_an_operator
    assert_same_representation <<~SOLUTION, <<~SAME
      let total left right = left + (twice right)
    SOLUTION
      let total left right = left + twice right
    SAME
  end

  def test_groups_a_minus_with_the_call_after_it
    assert_same_representation <<~SOLUTION, <<~SAME
      let total count = -(twice count) + 1
    SOLUTION
      let total count = -twice count + 1
    SAME
  end

  def test_groups_and_before_or
    assert_same_representation <<~SOLUTION, <<~SAME
      let both left right = (left = right) && (right > 1) || left < 0
    SOLUTION
      let both left right = left = right && right > 1 || left < 0
    SAME
  end

  def test_groups_cons_from_the_right
    solution = <<~SOLUTION
      let items count = count :: (count :: [])
    SOLUTION
    assert_same_representation solution, <<~SAME
      let items count = count :: count :: []
    SAME
    refute_same_representation solution, <<~DIFFERENT
      let items count = (count :: count) :: []
    DIFFERENT
  end

  def test_groups_pipes_from_the_left
    assert_same_representation <<~SOLUTION, <<~SAME
      let run value = (value |> double) >> show
    SOLUTION
      let run value = value |> double >> show
    SAME
  end

  def test_groups_power_from_the_right
    assert_same_representation <<~SOLUTION, <<~SAME
      let power left right = left ** (right ** 2.0)
    SOLUTION
      let power left right = left ** right ** 2.0
    SAME
  end
end
