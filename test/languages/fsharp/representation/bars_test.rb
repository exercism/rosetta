require "test_helper"

class FSharpRepresentationBarsTest < RosettaTest
  track "fsharp"

  def test_ignores_the_first_bar_of_a_match
    solution = <<~SOLUTION
      let size shape =
          match shape with
          | Circle -> 1
          | Square -> 2
    SOLUTION
    assert_same_representation solution, <<~SAME
      let size shape =
          match shape with
          Circle -> 1
          | Square -> 2
    SAME
    refute_same_representation solution, <<~DIFFERENT
      let size shape =
          match shape with
          | Circle -> 2
          | Square -> 1
    DIFFERENT
  end

  def test_ignores_the_first_bar_of_a_union
    assert_same_representation <<~SOLUTION, <<~SAME
      type Volume =
          | Liter of float
          | Pint of float
    SOLUTION
      type Volume =
          Liter of float
          | Pint of float
    SAME
  end

  def test_ignores_the_first_bar_of_an_enum
    assert_same_representation <<~SOLUTION, <<~SAME
      type Colour =
          | Red = 1
          | Blue = 2
    SOLUTION
      type Colour =
          Red = 1
          | Blue = 2
    SAME
  end
end
