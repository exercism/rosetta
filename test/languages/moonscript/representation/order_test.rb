require "test_helper"

class MoonscriptRepresentationOrderTest < RosettaTest
  track "moonscript"

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (left, right) -> left - right
    SOLUTION
      total = (left, right) -> right - left
    DIFFERENT
  end
end
