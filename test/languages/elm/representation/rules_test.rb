require "test_helper"

class ElmRepresentationRulesTest < RosettaTest
  track "elm"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      module Shop exposing (..)


      total =
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      double count =
          count * 2
    SOLUTION
      {- Doubles the count -}
      double count =
          count * 2
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      double count =
          count * 2
    SOLUTION
      -- Doubles the count
      double count =
          -- The result
          count * 2
    SAME
  end

  def test_drops_docs
    assert_same_representation <<~SOLUTION, <<~SAME
      double count =
          count * 2
    SOLUTION
      {-| Doubles the count.
      -}
      double count =
          count * 2
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop exposing (..)

      import Dict
      import Dict as D
      import Dict exposing (Dict)
      import Dict exposing (..)
      import Dict as D exposing (Dict)
      import Dict as D exposing (..)


      total =
          1
    SOLUTION
      module Shop exposing (..)


      total =
          1
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      total count =
          if count > 1 then count else 1
    SOLUTION
      total count =
          if count > 1 then
              count

          else
              1
    SAME
  end

  def test_keeps_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick first second =
          first
    SOLUTION
      pick first second =
          second
    DIFFERENT
  end

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double count =
          count * 2


      triple count =
          count * 3
    SOLUTION
      triple count =
          count * 3


      double count =
          count * 2
    DIFFERENT
  end
end
