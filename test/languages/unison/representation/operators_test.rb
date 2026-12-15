require "test_helper"

class UnisonRepresentationOperatorsTest < RosettaTest
  track "unison"

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : Nat -> Nat -> Nat
      total left right = left + right
    SOLUTION
      total : Nat -> Nat -> Nat
      total left right = left - right
    DIFFERENT
  end
end
