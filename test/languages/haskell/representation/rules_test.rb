require "test_helper"

class HaskellRepresentationRulesTest < RosettaTest
  track "haskell"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      double n = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      double n = n * 2 -- twice
    SOLUTION
      {- twice -}
      double n = n * 2
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- | Doubles a number
      double :: Int -> Int
      double n = n * 2
    SOLUTION
      double :: Int -> Int
      double n = n * 2
    SAME
  end

  def test_keeps_a_dot_as_a_field_with_overloaded_record_dot
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {-# LANGUAGE OverloadedRecordDot #-}

      getX p = p.x
    SOLUTION
      {-# LANGUAGE OverloadedRecordDot #-}

      getX p = p . x
    DIFFERENT
  end

  def test_keeps_a_dot_before_arguments_apart_from_composition
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      clean = f.g x
    SOLUTION
      clean = (f . g) x
    DIFFERENT
  end

  def test_keeps_equality_apart_from_inequality
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      same n = n == 1
    SOLUTION
      same n = n /= 1
    DIFFERENT
  end

  def test_keeps_mdo_apart_from_do
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      main = do
        line <- getLine
        pure line
    SOLUTION
      main = mdo
        line <- getLine
        pure line
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next n = n + 1
    SOLUTION
      next n = n - 1
    DIFFERENT
  end

  def test_keeps_the_export_list
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      module Maths (double) where

      double n = n * 2
    SOLUTION
      module Maths (double, triple) where

      double n = n * 2
    DIFFERENT
  end

  def test_keeps_the_order_of_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total a b = a - b
    SOLUTION
      total a b = b - a
    DIFFERENT
  end

  def test_keeps_tuple_sections_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {-# LANGUAGE TupleSections #-}

      pair = (, 1)
    SOLUTION
      {-# LANGUAGE TupleSections #-}

      pair = (1, )
    DIFFERENT
  end

  def test_treats_a_dot_without_spaces_as_composition
    assert_same_representation <<~SOLUTION, <<~SAME
      clean = filter (not . isSpace)
    SOLUTION
      clean = filter (not.isSpace)
    SAME
  end
end
