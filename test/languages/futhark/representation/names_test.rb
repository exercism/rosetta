require "test_helper"

class FutharkRepresentationNamesTest < RosettaTest
  track "futhark"

  def test_renames_existential_sizes
    assert_names(
      <<~SOLUTION,
        def make (count: i64): ?[length].[length]i32 = replicate count 0
      SOLUTION
      placeholders: %w[make count length],
      unchanged: %w[i64 i32]
    )
  end

  def test_renames_for_in_variables
    assert_names(
      <<~SOLUTION,
        def total (items: []i32) = loop count = 0 for item in items do count + item
      SOLUTION
      placeholders: %w[total items count item],
      unchanged: %w[]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        def add (left: i32) (right: i32): i32 = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[i32]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~'SOLUTION',
        def doubles (items: []i32) = map (\item -> item * 2) items
      SOLUTION
      placeholders: %w[doubles items item],
      unchanged: %w[map]
    )
  end

  def test_renames_local_functions
    assert_names(
      <<~SOLUTION,
        def total (items: []i32) = let double number = number * 2 in map double items
      SOLUTION
      placeholders: %w[total items double number],
      unchanged: %w[map]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        def double (number: i32) = let total = number + number in total
      SOLUTION
      placeholders: %w[double number total],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        def total (limit: i32) = loop count = 0 for index < limit do count + index
      SOLUTION
      placeholders: %w[total limit count index],
      unchanged: %w[]
    )
  end

  def test_renames_match_variables
    assert_names(
      <<~SOLUTION,
        def double (number: i32) = match number case 0 -> 0 case other -> other * 2
      SOLUTION
      placeholders: %w[double number other],
      unchanged: %w[]
    )
  end

  def test_renames_module_parameters
    assert_names(
      <<~SOLUTION,
        module wrapper (number: integral) = {
          def one = number.i32 1
        }
      SOLUTION
      placeholders: %w[wrapper number one],
      unchanged: %w[integral]
    )
  end

  def test_renames_module_types
    assert_names(
      <<~SOLUTION,
        module type shape = {
          val sides : i32
        }
      SOLUTION
      placeholders: %w[shape sides],
      unchanged: %w[i32]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module shapes = {
          def sides = 4
        }
      SOLUTION
      placeholders: %w[shapes sides],
      unchanged: %w[]
    )
  end

  def test_renames_names_in_function_types
    assert_names(
      <<~SOLUTION,
        def apply (maker: (length: i64) -> [length]i32) = maker 3
      SOLUTION
      placeholders: %w[apply maker length],
      unchanged: %w[i64 i32]
    )
  end

  def test_renames_operators
    assert_names(
      <<~SOLUTION,
        def (+++) (left: i32) (right: i32) = left + right
      SOLUTION
      placeholders: %w[+++ left right],
      unchanged: %w[i32]
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        def origin = {x = 0, y = 0}
      SOLUTION
      placeholders: %w[origin x y],
      unchanged: %w[]
    )
  end

  def test_renames_record_type_fields
    assert_names(
      <<~SOLUTION,
        type point = {x: i32, y: i32}
      SOLUTION
      placeholders: %w[point x y],
      unchanged: %w[i32]
    )
  end

  def test_renames_size_parameters
    assert_names(
      <<~SOLUTION,
        def head [length] (items: [length]i32) = items[0]
      SOLUTION
      placeholders: %w[head length items],
      unchanged: %w[i32]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        type tree 'item = #leaf item | #empty
      SOLUTION
      placeholders: %w[tree item #leaf #empty],
      unchanged: %w[]
    )
  end

  def test_renames_types_and_constructors
    assert_names(
      <<~SOLUTION,
        type colour = #red | #green

        def first: colour = #red
      SOLUTION
      placeholders: %w[colour #red #green first],
      unchanged: %w[]
    )
  end

  def test_renames_untyped_parameters
    assert_names(
      <<~SOLUTION,
        def double number = number * 2
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_uses_of_defined_names
    assert_names(
      <<~SOLUTION,
        def add (left: i32) (right: i32) = left + right

        def total = add 1 2
      SOLUTION
      placeholders: %w[add left right total],
      unchanged: %w[i32]
    )
  end

  def test_renames_value_specifications
    assert_names(
      <<~SOLUTION,
        module type shape = {
          val sides : i32
        }
      SOLUTION
      placeholders: %w[shape sides],
      unchanged: %w[i32]
    )
  end

  def test_renames_variables_in_constructor_patterns
    assert_names(
      <<~SOLUTION,
        type maybe = #some i32 | #none

        def unwrap (value: maybe) = match value case #some inner -> inner case #none -> 0
      SOLUTION
      placeholders: %w[maybe #some #none unwrap value inner],
      unchanged: %w[i32]
    )
  end

  def test_renames_variables_in_record_patterns
    assert_names(
      <<~SOLUTION,
        def total (point: {x: i32, y: i32}) = let {x = left, y} = point in left + y
      SOLUTION
      placeholders: %w[total point x y left],
      unchanged: %w[i32]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        def total (pair: (i32, i32)) = let (left, right) = pair in left + right
      SOLUTION
      placeholders: %w[total pair left right],
      unchanged: %w[i32]
    )
  end

  def test_renames_variables_in_typed_patterns
    assert_names(
      <<~SOLUTION,
        def total (pair: (i32, i32)) = let (left: i32, right) = pair in left + right
      SOLUTION
      placeholders: %w[total pair left right],
      unchanged: %w[i32]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        def total (items: []i32) = i32.sum items
      SOLUTION
      placeholders: %w[total items],
      unchanged: %w[i32 sum]
    )
  end

  def test_keeps_library_names_passed_as_values
    assert_names(
      <<~SOLUTION,
        def absolutes (items: []i32) = map i32.abs items
      SOLUTION
      placeholders: %w[absolutes items],
      unchanged: %w[i32 abs map]
    )
  end
end
