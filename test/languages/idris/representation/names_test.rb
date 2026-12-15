require "test_helper"

class IdrisRepresentationNamesTest < RosettaTest
  track "idris"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      module Maths

      add : Int -> Int -> Int
      add left right = left + right
    SOLUTION
      module Calculations

      plus : Int -> Int -> Int
      plus first second = first + second
    SAME
  end

  def test_renames_module_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        module Maths

        add : Int -> Int -> Int
        add left right = left + right
      SOLUTION
      placeholders: %w[Maths add left right],
      unchanged: %w[Int]
    )
  end

  def test_keeps_constructors_from_libraries
    assert_names(
      <<~SOLUTION,
        first : Maybe Int -> Int
        first Nothing = 0
        first (Just value) = value
      SOLUTION
      placeholders: %w[first value],
      unchanged: %w[Maybe Int Nothing Just]
    )
  end

  def test_keeps_functions_applied_in_types
    assert_names(
      <<~SOLUTION,
        keep : Vect (length items) Int -> Int
        keep = sum
      SOLUTION
      placeholders: %w[keep items],
      unchanged: %w[Vect length Int sum]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        score : List Int -> Int
        score items = sum (map abs items)
      SOLUTION
      placeholders: %w[score items],
      unchanged: %w[List Int sum map abs]
    )
  end

  def test_renames_constructors_written_with_a_signature
    assert_names(
      <<~SOLUTION,
        data Shape : Type where
          Circle : Shape
      SOLUTION
      placeholders: %w[Shape Circle],
      unchanged: %w[Type]
    )
  end

  def test_renames_data_types_and_constructors
    assert_names(
      <<~SOLUTION,
        data Shape = Circle Double | Square Double
      SOLUTION
      placeholders: %w[Shape Circle Square],
      unchanged: %w[Double]
    )
  end

  def test_renames_fields_in_record_updates
    assert_names(
      <<~SOLUTION,
        record Counter where
          constructor MkCounter
          count : Nat

        bump : Counter -> Counter
        bump counter = { count $= S } counter
      SOLUTION
      placeholders: %w[Counter MkCounter count bump counter],
      unchanged: %w[Nat S]
    )
  end

  def test_renames_interfaces_and_methods
    assert_names(
      <<~SOLUTION,
        interface Sized item where
          size : item -> Int
      SOLUTION
      placeholders: %w[Sized item size],
      unchanged: %w[Int]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~'SOLUTION',
        double : Int -> Int
        double = \count => count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[Int]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        score : Int -> Int
        score count = let twice = count * 2 in twice
      SOLUTION
      placeholders: %w[score count twice],
      unchanged: %w[Int]
    )
  end

  def test_renames_named_arguments_in_types
    assert_names(
      <<~SOLUTION,
        first : (size : Nat) -> Vect size Int -> Int
        first count items = 0
      SOLUTION
      placeholders: %w[first size count items],
      unchanged: %w[Nat Vect Int]
    )
  end

  def test_renames_names_in_case_branches
    assert_names(
      <<~SOLUTION,
        first : List Int -> Int
        first items = case items of
          (item :: rest) => item
          [] => 0
      SOLUTION
      placeholders: %w[first items item rest],
      unchanged: %w[List Int]
    )
  end

  def test_renames_names_in_where
    assert_names(
      <<~SOLUTION,
        score : Int -> Int
        score count = doubled + 1
          where
            doubled : Int
            doubled = count * 2
      SOLUTION
      placeholders: %w[score count doubled],
      unchanged: %w[Int]
    )
  end

  def test_renames_namespaces
    assert_names(
      <<~SOLUTION,
        namespace Helpers
          limit : Int
          limit = 1
      SOLUTION
      placeholders: %w[Helpers limit],
      unchanged: %w[Int]
    )
  end

  def test_renames_records_and_fields
    assert_names(
      <<~SOLUTION,
        record Point where
          constructor MkPoint
          horizontal : Int
      SOLUTION
      placeholders: %w[Point MkPoint horizontal],
      unchanged: %w[Int]
    )
  end

  def test_renames_the_methods_of_a_library_interface
    assert_names(
      <<~SOLUTION,
        data Shape = Circle

        Show Shape where
          show _ = "circle"

        describe : Int -> String
        describe count = show count
      SOLUTION
      placeholders: %w[Shape Circle show describe count],
      unchanged: %w[Show Int String]
    )
  end

  def test_renames_type_parameters_of_data_types
    assert_names(
      <<~SOLUTION,
        data Box element = Wrap element
      SOLUTION
      placeholders: %w[Box element Wrap],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_vectors
    assert_names(
      <<~SOLUTION,
        first : Vect size element -> element
        first items = head items
      SOLUTION
      placeholders: %w[first size element items],
      unchanged: %w[Vect head]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        same : element -> element
        same item = item
      SOLUTION
      placeholders: %w[same element item],
      unchanged: []
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        limit : Int
        limit = 4
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[Int]
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        keep : Maybe Int -> Maybe Int
        keep whole@(Just value) = whole
        keep Nothing = Nothing
      SOLUTION
      placeholders: %w[keep whole value],
      unchanged: %w[Maybe Int Just Nothing]
    )
  end

  def test_renames_variables_in_do_blocks
    assert_names(
      <<~SOLUTION,
        main : IO ()
        main = do
          line <- getLine
          putStrLn line
      SOLUTION
      placeholders: %w[main line],
      unchanged: %w[IO getLine putStrLn]
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        first : Maybe Int -> Int
        first (Just value) = value
        first Nothing = 0
      SOLUTION
      placeholders: %w[first value],
      unchanged: %w[Maybe Int Just Nothing]
    )
  end
end
