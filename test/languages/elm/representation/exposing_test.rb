require "test_helper"

class ElmRepresentationExposingTest < RosettaTest
  track "elm"

  def test_drops_the_exposing_list
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop exposing (total)


      total =
          1
    SOLUTION
      module Shop exposing (..)


      total =
          1
    SAME
  end

  def test_ignores_the_order_of_the_exposing_list
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop exposing (total, discount)


      total =
          1


      discount =
          2
    SOLUTION
      module Shop exposing (discount, total)


      total =
          1


      discount =
          2
    SAME
  end
end
