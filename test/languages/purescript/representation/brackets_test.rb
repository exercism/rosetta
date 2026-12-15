require "test_helper"

class PureScriptRepresentationBracketsTest < RosettaTest
  track "purescript"

  def test_ignores_brackets_around_patterns
    assert_same_representation <<~SOLUTION, <<~SAME
      first items = case items of
        (Just value) -> value
        _ -> 0
    SOLUTION
      first items = case items of
        Just value -> value
        _ -> 0
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total items = length ((filter even items))
    SOLUTION
      total items = length (filter even items)
    SAME
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total items = length (filter even items)
    SOLUTION
      total items = length filter even items
    DIFFERENT
  end

  def test_keeps_brackets_around_negation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      difference left right = left - (-right)
    SOLUTION
      difference left right = left - -right
    DIFFERENT
  end

  def test_keeps_brackets_in_operator_sections
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      scale left right = ((left + right) * _)
    SOLUTION
      scale left right = (left + right * _)
    DIFFERENT
  end

  def test_keeps_brackets_in_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      apply :: (Int -> Int) -> Int
    SOLUTION
      apply :: Int -> Int -> Int
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total left right count = (left + right) * count
    SOLUTION
      total left right count = left + right * count
    DIFFERENT
  end
end
