require "test_helper"

class HaskellRepresentationNamesTest < RosettaTest
  track "haskell"

  def test_keeps_names_from_outside_types
    assert_names(
      <<~SOLUTION,
        count :: Map.Map Int Int -> Int
        count m = Map.size m
      SOLUTION
      placeholders: %w[count m],
      unchanged: %w[Map size Int]
    )
  end

  def test_keeps_the_function_of_a_view_pattern
    assert_names(
      <<~SOLUTION,
        {-# LANGUAGE ViewPatterns #-}

        first (reverse -> x:_) = x
      SOLUTION
      placeholders: %w[first x],
      unchanged: %w[reverse]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        double xs = map succ xs
      SOLUTION
      placeholders: %w[double xs],
      unchanged: %w[map succ]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Sized a where
          size :: a -> Int
      SOLUTION
      placeholders: %w[Sized a size],
      unchanged: %w[Int]
    )
  end

  def test_renames_comprehension_variables
    assert_names(
      <<~SOLUTION,
        doubles xs = [n * 2 | n <- xs]
      SOLUTION
      placeholders: %w[doubles xs n],
      unchanged: []
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        double n = n * 2
      SOLUTION
      placeholders: %w[double n],
      unchanged: []
    )
  end

  def test_renames_functions_defined_as_infix
    assert_names(
      <<~SOLUTION,
        left `plus` right = left + right
      SOLUTION
      placeholders: %w[left plus right],
      unchanged: %w[+]
    )
  end

  def test_renames_gadt_constructors
    assert_names(
      <<~SOLUTION,
        data Shape where
          Circle :: Double -> Shape
      SOLUTION
      placeholders: %w[Shape Circle],
      unchanged: %w[Double]
    )
  end

  def test_renames_infix_constructors
    assert_names(
      <<~SOLUTION,
        data Complex = Double :+ Double
      SOLUTION
      placeholders: %w[Complex :+],
      unchanged: %w[Double]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~'SOLUTION',
        inc = \n -> n + 1
      SOLUTION
      placeholders: %w[inc n],
      unchanged: []
    )
  end

  def test_renames_local_definitions
    assert_names(
      <<~SOLUTION,
        total xs = sum ys
          where ys = map abs xs
      SOLUTION
      placeholders: %w[total xs ys],
      unchanged: %w[sum map abs]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Leap (isLeap) where

        isLeap year = year == 4
      SOLUTION
      placeholders: %w[Leap isLeap year],
      unchanged: []
    )
  end

  def test_renames_names_in_signatures
    assert_names(
      <<~SOLUTION,
        double :: Int -> Int
        double n = n * 2
      SOLUTION
      placeholders: %w[double n],
      unchanged: %w[Int]
    )
  end

  def test_renames_newtypes
    assert_names(
      <<~SOLUTION,
        newtype Name = Label String
      SOLUTION
      placeholders: %w[Name Label],
      unchanged: %w[String]
    )
  end

  def test_renames_operators_bound_to_a_value
    assert_names(
      <<~SOLUTION,
        (+++) = (++)
      SOLUTION
      placeholders: %w[+++],
      unchanged: %w[++]
    )
  end

  def test_renames_operators_defined_in_brackets
    assert_names(
      <<~SOLUTION,
        (|>) x f = f x
      SOLUTION
      placeholders: %w[|> x f],
      unchanged: []
    )
  end

  def test_renames_operators_that_are_defined
    assert_names(
      <<~SOLUTION,
        x |> f = f x
      SOLUTION
      placeholders: %w[x |> f],
      unchanged: []
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        data Point = Point { px :: Int }
      SOLUTION
      placeholders: %w[Point px],
      unchanged: %w[Int]
    )
  end

  def test_renames_the_operator_in_a_fixity_declaration
    assert_names(
      <<~SOLUTION,
        infixl 1 |>
        x |> f = f x
      SOLUTION
      placeholders: %w[|> x f],
      unchanged: []
    )
  end

  def test_renames_the_parameters_of_a_function_with_several_patterns
    assert_names(
      <<~SOLUTION,
        f (Just x) other = x
      SOLUTION
      placeholders: %w[f x other],
      unchanged: %w[Just]
    )
  end

  def test_renames_type_synonyms
    assert_names(
      <<~SOLUTION,
        type Grid = [[Int]]
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[Int]
    )
  end

  def test_renames_type_variables_in_constraints
    assert_names(
      <<~SOLUTION,
        biggest :: Ord k => k -> k
        biggest key = key
      SOLUTION
      placeholders: %w[biggest k key],
      unchanged: %w[Ord]
    )
  end

  def test_renames_type_variables_in_data_types
    assert_names(
      <<~SOLUTION,
        data Box a = Box a
      SOLUTION
      placeholders: %w[Box a],
      unchanged: []
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        same :: a -> a
        same value = value
      SOLUTION
      placeholders: %w[same a value],
      unchanged: []
    )
  end

  def test_renames_types_and_constructors
    assert_names(
      <<~SOLUTION,
        data Shape = Circle Double
      SOLUTION
      placeholders: %w[Shape Circle],
      unchanged: %w[Double]
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        limit = 4
      SOLUTION
      placeholders: %w[limit],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        total whole@(first, second) = whole
      SOLUTION
      placeholders: %w[total whole first second],
      unchanged: []
    )
  end

  def test_renames_variables_in_case_alternatives
    assert_names(
      <<~SOLUTION,
        unwrap m = case m of
          Just x -> x
      SOLUTION
      placeholders: %w[unwrap m x],
      unchanged: %w[Just]
    )
  end

  def test_renames_variables_in_do_blocks
    assert_names(
      <<~SOLUTION,
        main = do
          line <- getLine
          putStrLn line
      SOLUTION
      placeholders: %w[main line],
      unchanged: %w[getLine putStrLn]
    )
  end

  def test_renames_variables_in_let_bindings
    assert_names(
      <<~SOLUTION,
        main = do
          let count = 1
          print count
      SOLUTION
      placeholders: %w[main count],
      unchanged: %w[print]
    )
  end

  def test_renames_variables_in_pattern_guards
    assert_names(
      <<~SOLUTION,
        half m
          | Just n <- m = n
          | otherwise = 0
      SOLUTION
      placeholders: %w[half m n],
      unchanged: %w[Just otherwise]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        size (x:xs) = 1 + size xs
      SOLUTION
      placeholders: %w[size x xs],
      unchanged: []
    )
  end

  def test_renames_variables_in_where_tuple_bindings
    assert_names(
      <<~SOLUTION,
        total pair = left + right
          where (left, right) = pair
      SOLUTION
      placeholders: %w[total pair left right],
      unchanged: []
    )
  end

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      double number = number * 2
    SOLUTION
      double n = n * 2
    SAME
  end
end
