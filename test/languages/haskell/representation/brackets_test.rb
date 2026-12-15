require "test_helper"

class HaskellRepresentationBracketsTest < RosettaTest
  track "haskell"

  def test_ignores_brackets_around_a_function_application
    assert_same_representation <<~SOLUTION, <<~SAME
      double n = f n 1
    SOLUTION
      double n = (f n) 1
    SAME
  end

  def test_ignores_brackets_around_a_whole_body
    assert_same_representation <<~SOLUTION, <<~SAME
      double n = f n
    SOLUTION
      double n = (f n)
    SAME
  end

  def test_ignores_brackets_in_types
    assert_same_representation <<~SOLUTION, <<~SAME
      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      add :: Int -> (Int -> Int)
      add left right = left + right
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      double n = f (g n)
    SOLUTION
      double n = f ((g n))
    SAME
  end

  def test_keeps_brackets_around_a_negative_number
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      square n = (-n) ^ 2
    SOLUTION
      square n = -n ^ 2
    DIFFERENT
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double n = f (g n)
    SOLUTION
      double n = f g n
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total a b c = a - (b - c)
    SOLUTION
      total a b c = a - b - c
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total a b c = (a + b) * c
    SOLUTION
      total a b c = a + b * c
    DIFFERENT
  end
end
