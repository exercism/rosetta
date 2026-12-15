require "test_helper"

class IdrisRepresentationOperatorsTest < RosettaTest
  track "idris"

  def test_keeps_operator_sections
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      increment : List Int -> List Int
      increment = map (+ 1)
    SOLUTION
      increment : List Int -> List Int
      increment = map + 1
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      score : Int -> Int -> Int
      score left right = left + right
    SOLUTION
      score : Int -> Int -> Int
      score left right = left - right
    DIFFERENT
  end
end
