require "test_helper"

class CairoRepresentationRulesTest < RosettaTest
  track "cairo"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      pub fn add(left: u32, right: u32 -> u32 {
    SOLUTION
  end

  def test_drops_braced_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      use core::dict::{Felt252Dict, Felt252DictTrait};

      pub fn count() -> u32 {
          1
      }
    SOLUTION
      pub fn count() -> u32 {
          1
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      pub fn add(left: u32, right: u32) -> u32 {
          left + right // the sum
      }
    SOLUTION
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Adds two numbers.
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SOLUTION
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      use core::array::ArrayTrait;

      pub fn count() -> u32 {
          1
      }
    SOLUTION
      pub fn count() -> u32 {
          1
      }
    SAME
  end

  def test_drops_public_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      pub use core::dict::Felt252Dict;

      pub fn count() -> u32 {
          1
      }
    SOLUTION
      pub fn count() -> u32 {
          1
      }
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          0b11
      }
    SOLUTION
      pub fn total() -> u32 {
          3
      }
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn is_big(count: u32) -> bool {
          if (count > 1) {
              true
          } else {
              false
          }
      }
    SOLUTION
      pub fn is_big(count: u32) -> bool {
          if count > 1 {
              true
          } else {
              false
          }
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total(left: u32, right: u32) -> u32 {
          let sum = (left + right);
          sum
      }
    SOLUTION
      pub fn total(left: u32, right: u32) -> u32 {
          let sum = left + right;
          sum
      }
    SAME
  end

  def test_ignores_const_before_fn
    assert_same_representation <<~SOLUTION, <<~SAME
      pub const fn minutes() -> u32 {
          40
      }
    SOLUTION
      pub fn minutes() -> u32 {
          40
      }
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          1_000_u32
      }
    SOLUTION
      pub fn total() -> u32 {
          1000_u32
      }
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          1_000
      }
    SOLUTION
      pub fn total() -> u32 {
          1000
      }
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn one() -> u32 {
          let count = 1;;
          count
      }
    SOLUTION
      pub fn one() -> u32 {
          let count = 1;
          count
      }
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u8 {
          31_u8
      }
    SOLUTION
      pub fn total() -> u8 {
          0x1F_u8
      }
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          0x1F
      }
    SOLUTION
      pub fn total() -> u32 {
          31
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SOLUTION
      pub fn add(left: u32,
                 right: u32) -> u32 { left
          +
          right }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          0o17
      }
    SOLUTION
      pub fn total() -> u32 {
          15
      }
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn total() -> u32 {
          add(1, 2,)
      }
    SOLUTION
      pub fn total() -> u32 {
          add(1, 2)
      }
    SAME
  end

  def test_ignores_trailing_commas_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn add(left: u32, right: u32,) -> u32 {
          left + right
      }
    SOLUTION
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_keeps_array_macro_forms_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn zeros() -> Array<u32> {
          array![0; 5]
      }
    SOLUTION
      pub fn zeros() -> Array<u32> {
          array![0, 5]
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn scale(left: u32, right: u32) -> u32 {
          (left + right) * left
      }
    SOLUTION
      pub fn scale(left: u32, right: u32) -> u32 {
          left + right * left
      }
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn link() -> ByteArray {
          "http://example"
      }
    SOLUTION
      pub fn link() -> ByteArray {
          "http:"
      }
    DIFFERENT
  end

  def test_keeps_fields_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn get_x(point: Point) -> u32 {
          let Point { x, y } = point;
          x
      }
    SOLUTION
      pub fn get_x(point: Point) -> u32 {
          let Point { x, y: y } = point;
          y
      }
    DIFFERENT
  end

  def test_keeps_final_expressions_apart_from_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn one() -> u32 {
          1
      }
    SOLUTION
      pub fn one() -> u32 {
          1;
      }
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn total() -> u8 {
          10_u8
      }
    SOLUTION
      pub fn total() -> u8 {
          10
      }
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn total() -> u32 {
          1000
      }
    SOLUTION
      pub fn total() -> u32 {
          100
      }
    DIFFERENT
  end

  def test_keeps_short_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn greeting() -> felt252 {
          'hello'
      }
    SOLUTION
      pub fn greeting() -> ByteArray {
          "hello"
      }
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn greeting() -> ByteArray {
          "hello"
      }
    SOLUTION
      pub fn greeting() -> ByteArray {
          "goodbye"
      }
    DIFFERENT
  end

  def test_keeps_uses_of_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn total(left: u32, right: u32) -> u32 {
          let sum = left + right;
          sum
      }
    SOLUTION
      pub fn total(left: u32, right: u32) -> u32 {
          let sum = left + left;
          sum
      }
    DIFFERENT
  end

  def test_writes_shorthand_fields_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn origin(x: u32) -> Point {
          Point { x }
      }
    SOLUTION
      pub fn origin(x: u32) -> Point {
          Point { x: x }
      }
    SAME
  end

  def test_writes_shorthand_fields_in_patterns_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn get_x(point: Point) -> u32 {
          let Point { x } = point;
          x
      }
    SOLUTION
      pub fn get_x(point: Point) -> u32 {
          let Point { x: x } = point;
          x
      }
    SAME
  end
end
