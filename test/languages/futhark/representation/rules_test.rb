require "test_helper"

class FutharkRepresentationRulesTest < RosettaTest
  track "futhark"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      def total = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Adds one
      def add_one (number: i32) =
        number + 1 -- the sum
    SOLUTION
      def add_one (number: i32) =
        number + 1
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- | Adds one.
      def add_one (number: i32) = number + 1
    SOLUTION
      def add_one (number: i32) = number + 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import "lib/github.com/diku-dk/sorts/merge_sort"

      def double (number: i32) = number * 2
    SOLUTION
      def double (number: i32) = number * 2
    SAME
  end

  def test_drops_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      open i32

      def double (number: i32) = number * 2
    SOLUTION
      def double (number: i32) = number * 2
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def limit = 5
    SOLUTION
      def limit = 0b101
    SAME
  end

  def test_ignores_brackets_around_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      def total (step: i32 -> i32 -> i32) (left: i32) (right: i32) = (step left) right
    SOLUTION
      def total (step: i32 -> i32 -> i32) (left: i32) (right: i32) = step left right
    SAME
  end

  def test_ignores_brackets_around_operands
    assert_same_representation <<~SOLUTION, <<~SAME
      def total (left: i32) (right: i32) (scale: i32) = (left + right) * scale
    SOLUTION
      def total (left: i32) (right: i32) (scale: i32) = (left + right) * (scale)
    SAME
  end

  def test_ignores_brackets_around_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      def double (number: i32) = number * 2
    SOLUTION
      def double ((number: i32)) = number * 2
    SAME
  end

  def test_ignores_brackets_around_tighter_operators
    assert_same_representation <<~SOLUTION, <<~SAME
      def either (left: bool) (middle: bool) (right: bool) = left || (middle && right)
    SOLUTION
      def either (left: bool) (middle: bool) (right: bool) = left || middle && right
    SAME
  end

  def test_ignores_brackets_around_types
    assert_same_representation <<~SOLUTION, <<~SAME
      def double (items: []i32) = items
    SOLUTION
      def double (items: ([]i32)) = items
    SAME
  end

  def test_ignores_digit_separators_before_integer_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      def limit = 1000i64
    SOLUTION
      def limit = 1_000i64
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      def limit = 1000
    SOLUTION
      def limit = 1_000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      def price = 1000.0
    SOLUTION
      def price = 1e3
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_integer_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      def limit = 128u32
    SOLUTION
      def limit = 0x80u32
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def limit = 31
    SOLUTION
      def limit = 0x1F
    SAME
  end

  def test_ignores_in_between_lets
    assert_same_representation <<~SOLUTION, <<~SAME
      def total = let left = 1 in let right = 2 in left + right
    SOLUTION
      def total = let left = 1 let right = 2 in left + right
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      def add (left: i32) (right: i32): i32 = left + right
    SOLUTION
      def add (left: i32) (right: i32): i32 =
          left
        + right
    SAME
  end

  def test_ignores_the_point_before_float_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      def price = 1.0f64
    SOLUTION
      def price = 1f64
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      def items = [1, 2,]
    SOLUTION
      def items = [1, 2]
    SAME
  end

  def test_ignores_trailing_commas_in_records
    assert_same_representation <<~SOLUTION, <<~SAME
      def point = {x = 1, y = 2,}
    SOLUTION
      def point = {x = 1, y = 2}
    SAME
  end

  def test_ignores_trailing_zeros_before_float_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      def price = 1.5f32
    SOLUTION
      def price = 1.50f32
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      def price = 1.5
    SOLUTION
      def price = 1.50
    SAME
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total (items: []i32) = reduce (+) 0 (map (+ 1) items)
    SOLUTION
      def total (items: []i32) = reduce (+) 0 map (+ 1) items
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total (left: i32) (right: i32) (scale: i32) = (left + right) * scale
    SOLUTION
      def total (left: i32) (right: i32) (scale: i32) = left + right * scale
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def letter = 'a'
    SOLUTION
      def letter = "a"
    DIFFERENT
  end

  def test_keeps_entry_apart_from_def
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def double (number: i32) = number * 2
    SOLUTION
      entry double (number: i32) = number * 2
    DIFFERENT
  end

  def test_keeps_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      def text = "a\nb"
    SOLUTION
      def text = "a\tb"
    DIFFERENT
  end

  def test_keeps_exclusive_ranges_apart_from_descending_ranges
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def upto (limit: i64) = 1..<limit
    SOLUTION
      def upto (limit: i64) = 1..>limit
    DIFFERENT
  end

  def test_keeps_exclusive_ranges_apart_from_inclusive_ranges
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def upto (limit: i64) = 1..<limit
    SOLUTION
      def upto (limit: i64) = 1...limit
    DIFFERENT
  end

  def test_keeps_float_suffixes_apart_from_plain_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def price = 1.0f32
    SOLUTION
      def price = 1.0
    DIFFERENT
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def price = 1.0f32
    SOLUTION
      def price = 1.0f64
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def limit = 1
    SOLUTION
      def limit = 1.0
    DIFFERENT
  end

  def test_keeps_index_lists_apart_from_chained_indexes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def cell (rows: [][]i32) (row: i64) (column: i64) = rows[row, column]
    SOLUTION
      def cell (rows: [][]i32) (row: i64) (column: i64) = rows[row][column]
    DIFFERENT
  end

  def test_keeps_index_sections_apart_from_field_sections
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def column (rows: [][]i32) (index: i32) = map (.[index]) rows
    SOLUTION
      def column (rows: [][]i32) (index: i32) = map (.index) rows
    DIFFERENT
  end

  def test_keeps_indexes_apart_from_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def set (items: []i32) (index: i32) = let items[index] = 1 in items
    SOLUTION
      def set (items: []i32) (index: i32) = let items index = 1 in items
    DIFFERENT
  end

  def test_keeps_integer_suffixes_apart_from_plain_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def limit = 1i32
    SOLUTION
      def limit = 1
    DIFFERENT
  end

  def test_keeps_integer_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def limit = 1i32
    SOLUTION
      def limit = 1i64
    DIFFERENT
  end

  def test_keeps_lifted_types_apart_from_size_dependent_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type~ point = i32
    SOLUTION
      type^ point = i32
    DIFFERENT
  end

  def test_keeps_local_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def double (number: i32) = number * 2
    SOLUTION
      local def double (number: i32) = number * 2
    DIFFERENT
  end

  def test_keeps_newline_characters_apart_from_letters
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      def letter = '\n'
    SOLUTION
      def letter = 'n'
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def limit = 10
    SOLUTION
      def limit = 11
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def next (count: i32) = count + 1
    SOLUTION
      def next (count: i32) = count - 1
    DIFFERENT
  end

  def test_keeps_other_escapes_apart_from_newlines
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      def greeting = "a\tb"
    SOLUTION
      def greeting = "a\nb"
    DIFFERENT
  end

  def test_keeps_other_escapes_apart_from_their_letter
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      def greeting = "a\tb"
    SOLUTION
      def greeting = "atb"
    DIFFERENT
  end

  def test_keeps_ranges_with_steps_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def upto (limit: i64) = 1..2...limit
    SOLUTION
      def upto (limit: i64) = 1...limit
    DIFFERENT
  end

  def test_keeps_record_field_values_apart_from_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def first {count = ()} = count
    SOLUTION
      def first {count : ()} = count
    DIFFERENT
  end

  def test_keeps_record_fields_apart_from_punned_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def first {left = right} = right
    SOLUTION
      def first {left, right} = right
    DIFFERENT
  end

  def test_keeps_return_types_apart_from_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def run (input: i32): () = ()
    SOLUTION
      def run (input: i32) () = ()
    DIFFERENT
  end

  def test_keeps_return_types_of_lambdas_apart_from_parameters
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      def run = \input: () -> input
    SOLUTION
      def run = \input () -> input
    DIFFERENT
  end

  def test_keeps_return_types_of_let_functions_apart_from_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def run = let call input: () = input in call
    SOLUTION
      def run = let call input () = input in call
    DIFFERENT
  end

  def test_keeps_signed_integers_apart_from_unsigned_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def limit = 1u32
    SOLUTION
      def limit = 1i32
    DIFFERENT
  end

  def test_keeps_slice_ends_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def tail (items: []i32) (start: i64) = items[start:]
    SOLUTION
      def tail (items: []i32) (start: i64) = items[:start]
    DIFFERENT
  end

  def test_keeps_spaces_apart_from_strings_of_quotes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def letter = ' '
    SOLUTION
      def letter = "' '"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greeting = "hello"
    SOLUTION
      def greeting = "goodbye"
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def gap (left: i32) (right: i32) = left - right
    SOLUTION
      def gap (left: i32) (right: i32) = right - left
    DIFFERENT
  end

  def test_keeps_type_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      type point = i32
    SOLUTION
      type^ point = i32
    DIFFERENT
  end

  def test_keeps_type_parameter_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def identity 'item (value: item) = value
    SOLUTION
      def identity '^item (value: item) = value
    DIFFERENT
  end

  def test_keeps_unique_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def identity (items: *[]i32) = items
    SOLUTION
      def identity (items: []i32) = items
    DIFFERENT
  end

  def test_keeps_uses_of_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total (left: i32) (right: i32) = let sum = left + right in sum
    SOLUTION
      def total (left: i32) (right: i32) = let sum = left + left in sum
    DIFFERENT
  end

  def test_keeps_with_indexes_apart_from_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def set (items: []i32) (index: i32) = items with [index] = 1
    SOLUTION
      def set (items: []i32) (index: i32) = items with index = 1
    DIFFERENT
  end

  def test_treats_top_level_let_as_def
    assert_same_representation <<~SOLUTION, <<~SAME
      def double (number: i32) = number * 2
    SOLUTION
      let double (number: i32) = number * 2
    SAME
  end
end
