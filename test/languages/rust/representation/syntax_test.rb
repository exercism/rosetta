require "test_helper"

class RustRepresentationSyntaxTest < RosettaTest
  track "rust"

  def test_ignores_a_semicolon_after_a_compound_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      fn grow(count: &mut u32) {
          *count += 1;
      }
    SOLUTION
      fn grow(count: &mut u32) {
          *count += 1
      }
    SAME
  end

  def test_ignores_a_semicolon_after_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      fn reset(count: &mut u32) {
          *count = 0;
      }
    SOLUTION
      fn reset(count: &mut u32) {
          *count = 0
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          let total = (1 + 2) + (3 * 4);
      }
    SOLUTION
      fn run() {
          let total = 1 + 2 + 3 * 4;
      }
    SAME
  end

  def test_ignores_empty_statements_after_items
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Point;;
    SOLUTION
      struct Point;
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          let count = 1;;
      }
    SOLUTION
      fn run() {
          let count = 1;
      }
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      const ITEMS: [u8; 2] = [1, 2,];
    SOLUTION
      const ITEMS: [u8; 2] = [1, 2];
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          add(1, 2,);
      }
    SOLUTION
      fn run() {
          add(1, 2);
      }
    SAME
  end

  def test_ignores_trailing_commas_in_structs
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Point {
          horizontal: u32,
      }
    SOLUTION
      struct Point {
          horizontal: u32
      }
    SAME
  end

  def test_keeps_a_match_arm_block_with_two_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          match count {
              1 => { log(); 2 },
              _ => 3,
          };
      }
    SOLUTION
      fn run() {
          match count {
              1 => 2,
              _ => 3,
          };
      }
    DIFFERENT
  end

  def test_keeps_a_semicolon_that_drops_the_value
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn count() -> u8 {
          1
      }
    SOLUTION
      fn count() {
          1;
      }
    DIFFERENT
  end

  def test_keeps_array_lengths_apart_from_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          let items = [0; 5];
      }
    SOLUTION
      fn run() {
          let items = [0, 5];
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          let total = (1 + 2) * 3;
      }
    SOLUTION
      fn run() {
          let total = 1 + 2 * 3;
      }
    DIFFERENT
  end

  def test_keeps_macro_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          check(vec![[1, 2]]);
      }
    SOLUTION
      fn run() {
          check(vec![(1, 2)]);
      }
    DIFFERENT
  end

  def test_keeps_macro_tokens_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn lower(count: i32) -> Vec<i32> {
          vec![count - 1]
      }
    SOLUTION
      fn lower(count: i32) -> Vec<i32> {
          vec![count, -1]
      }
    DIFFERENT
  end

  def test_keeps_shorthand_patterns_with_more_fields_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn read(point: Point) {
          let Point { horizontal, .. } = point;
      }
    SOLUTION
      fn read(point: Point) {
          let Point { horizontal } = point;
      }
    DIFFERENT
  end

  def test_keeps_vec_lengths_apart_from_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn run() {
          let items = vec![0; 5];
      }
    SOLUTION
      fn run() {
          let items = vec![0, 5];
      }
    DIFFERENT
  end

  def test_treats_an_empty_match_arm_block_as_a_unit
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          match count {
              1 => {},
              _ => 3,
          };
      }
    SOLUTION
      fn run() {
          match count {
              1 => (),
              _ => 3,
          };
      }
    SAME
  end

  def test_unwraps_a_match_arm_block_with_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          match count {
              1 => { total = 2; }
              _ => total = 3,
          };
      }
    SOLUTION
      fn run() {
          match count {
              1 => total = 2,
              _ => total = 3,
          };
      }
    SAME
  end

  def test_unwraps_a_match_arm_block_with_one_expression
    assert_same_representation <<~SOLUTION, <<~SAME
      fn run() {
          match count {
              1 => { 2 },
              _ => 3,
          };
      }
    SOLUTION
      fn run() {
          match count {
              1 => 2,
              _ => 3,
          };
      }
    SAME
  end

  def test_writes_shorthand_fields_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      fn origin(horizontal: u32) -> Point {
          Point { horizontal }
      }
    SOLUTION
      fn origin(horizontal: u32) -> Point {
          Point { horizontal: horizontal }
      }
    SAME
  end

  def test_writes_shorthand_patterns_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      fn read(point: Point) {
          let Point { horizontal } = point;
      }
    SOLUTION
      fn read(point: Point) {
          let Point { horizontal: horizontal } = point;
      }
    SAME
  end
end
