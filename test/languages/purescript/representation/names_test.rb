require "test_helper"

class PureScriptRepresentationNamesTest < RosettaTest
  track "purescript"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      module Maths where

      add :: Int -> Int -> Int
      add left right = left + right
    SOLUTION
      module Calculations where

      plus :: Int -> Int -> Int
      plus first second = first + second
    SAME
  end

  def test_keeps_method_names_in_instances
    assert_names(
      <<~SOLUTION,
        instance showShape :: Show Shape where
          show _ = "shape"
      SOLUTION
      placeholders: %w[showShape],
      unchanged: %w[Show Shape show]
    )
  end

  def test_keeps_names_from_imports
    assert_names(
      <<~SOLUTION,
        import Data.Array as Array

        evens items = Array.filter even items
      SOLUTION
      placeholders: %w[evens items],
      unchanged: %w[Array filter even]
    )
  end

  def test_renames_instances
    assert_names(
      <<~SOLUTION,
        instance showShape :: Show Shape where
          show _ = "shape"
      SOLUTION
      placeholders: %w[showShape],
      unchanged: %w[Show show]
    )
  end

  def test_renames_module_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        module Maths where

        add :: Int -> Int -> Int
        add left right = left + right
      SOLUTION
      placeholders: %w[Maths add left right],
      unchanged: %w[Int]
    )
  end

  def test_keeps_constructors_from_libraries
    assert_names(
      <<~SOLUTION,
        first items = case items of
          Just value -> value
          Nothing -> 0
      SOLUTION
      placeholders: %w[first items value],
      unchanged: %w[Just Nothing]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        total items = Array.length (Array.filter even items)
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[Array length filter even]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Sized item where
          size :: item -> Int
      SOLUTION
      placeholders: %w[Sized item size],
      unchanged: %w[Int]
    )
  end

  def test_renames_data_types_and_constructors
    assert_names(
      <<~SOLUTION,
        data Shape = Circle Int | Square Int
      SOLUTION
      placeholders: %w[Shape Circle Square],
      unchanged: %w[Int]
    )
  end

  def test_renames_derived_instances
    assert_names(
      <<~SOLUTION,
        derive instance eqName :: Eq Name
      SOLUTION
      placeholders: %w[eqName],
      unchanged: %w[Eq Name]
    )
  end

  def test_renames_labels_in_record_types
    assert_names(
      <<~SOLUTION,
        type Counter = { count :: Int }
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[Int]
    )
  end

  def test_renames_methods_in_classes_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        class Sized item where
          size :: item -> Int

        instance sizedName :: Sized Name where
          size _ = 1
      SOLUTION
      placeholders: %w[Sized item size sizedName],
      unchanged: %w[Int Name]
    )
  end

  def test_renames_names_in_case_branches
    assert_names(
      <<~SOLUTION,
        total items = case items of
          [first, second] -> first + second
          _ -> 0
      SOLUTION
      placeholders: %w[total items first second],
      unchanged: []
    )
  end

  def test_renames_names_in_lambdas_and_lets
    assert_names(
      <<~'SOLUTION',
        double = \count -> let twice = count * 2 in twice
      SOLUTION
      placeholders: %w[double count twice],
      unchanged: []
    )
  end

  def test_renames_names_in_where
    assert_names(
      <<~SOLUTION,
        total count = doubled + 1
          where
          doubled = count * 2
      SOLUTION
      placeholders: %w[total count doubled],
      unchanged: []
    )
  end

  def test_renames_newtypes_and_constructors
    assert_names(
      <<~SOLUTION,
        newtype Name = Label String
      SOLUTION
      placeholders: %w[Name Label],
      unchanged: %w[String]
    )
  end

  def test_renames_operators_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        infixl 6 add as +++

        add left right = left + right
      SOLUTION
      placeholders: %w[add +++ left right],
      unchanged: %w[+]
    )
  end

  def test_renames_record_labels
    assert_names(
      <<~SOLUTION,
        type Point = { x :: Int }

        origin = { x: 0 }
      SOLUTION
      placeholders: %w[Point x origin],
      unchanged: %w[Int]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Point = Int
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[Int]
    )
  end

  def test_renames_type_variables_in_data
    assert_names(
      <<~SOLUTION,
        data Box element = Wrap element
      SOLUTION
      placeholders: %w[Box element Wrap],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_instances
    assert_names(
      <<~SOLUTION,
        instance showTree :: Show item => Show (Tree item) where
          show _ = "tree"
      SOLUTION
      placeholders: %w[showTree item],
      unchanged: %w[Show Tree show]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        same :: forall element. element -> element
        same item = item
      SOLUTION
      placeholders: %w[same element item],
      unchanged: []
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        limit :: Int
        limit = 4
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[Int]
    )
  end

  def test_renames_variables_in_array_and_record_patterns
    assert_names(
      <<~SOLUTION,
        sum [first, second] { extra: bonus } = first + second + bonus
      SOLUTION
      placeholders: %w[sum first second bonus],
      unchanged: %w[extra]
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        keep whole@(Just value) = whole
      SOLUTION
      placeholders: %w[keep whole value],
      unchanged: %w[Just]
    )
  end

  def test_renames_variables_in_pattern_guards
    assert_names(
      <<~SOLUTION,
        first items
          | Just value <- head items = value
          | otherwise = 0
      SOLUTION
      placeholders: %w[first items value],
      unchanged: %w[Just head otherwise]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        first (Just value) = value
        first Nothing = 0
      SOLUTION
      placeholders: %w[first value],
      unchanged: %w[Just Nothing]
    )
  end
end
