require "test_helper"

class OdinRepresentationSyntaxTest < RosettaTest
  track "odin"

  def test_ignores_brackets_around_a_single_result
    assert_same_representation <<~SOLUTION, <<~SAME
      one :: proc() -> (int) {
      	return 1
      }
    SOLUTION
      one :: proc() -> int {
      	return 1
      }
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      run :: proc(count: int) {
      	if (count > 1) {
      		fmt.println(count)
      	}
      }
    SOLUTION
      run :: proc(count: int) {
      	if count > 1 {
      		fmt.println(count)
      	}
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      next :: proc(left, right: int) -> int {
      	return (left + right)
      }
    SOLUTION
      next :: proc(left, right: int) -> int {
      	return left + right
      }
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      count :: proc() {
      	first := 1
      	second := 2
      }
    SOLUTION
      count :: proc() {
      	first := 1; second := 2;
      }
    SAME
  end

  def test_ignores_spaces_after_minus
    assert_same_representation <<~SOLUTION, <<~SAME
      LOW :: -1
    SOLUTION
      LOW :: - 1
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      Point :: struct { left, right: int }
    SOLUTION
      Point :: struct {
      	left, right: int,
      }
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      twice :: proc(left, right: int) -> int {
      	return (left + right) * 2
      }
    SOLUTION
      twice :: proc(left, right: int) -> int {
      	return left + right * 2
      }
    DIFFERENT
  end

  def test_keeps_named_results_in_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      one :: proc() -> (number: int) {
      	return 1
      }
    SOLUTION
      one :: proc() -> int {
      	return 1
      }
    DIFFERENT
  end

  def test_keeps_statements_after_a_do_body_outside_it
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check :: proc(count: int) {
      	if count > 1 do fmt.println(count)
      	fmt.println(0)
      }
    SOLUTION
      check :: proc(count: int) {
      	if count > 1 {
      		fmt.println(count)
      		fmt.println(0)
      	}
      }
    DIFFERENT
  end

  def test_keeps_ternary_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick :: proc(left, right, other: int) -> int {
      	return left if right > 0 else other
      }
    SOLUTION
      pick :: proc(left, right, other: int) -> int {
      	return right if left > 0 else other
      }
    DIFFERENT
  end

  def test_treats_both_ternaries_as_one
    assert_same_representation <<~SOLUTION, <<~SAME
      pick :: proc(left, right, other: int) -> int {
      	return left if right > 0 else other
      }
    SOLUTION
      pick :: proc(left, right, other: int) -> int {
      	return right > 0 ? left : other
      }
    SAME
  end

  def test_treats_do_as_braces_in_else
    assert_same_representation <<~SOLUTION, <<~SAME
      check :: proc(count: int) {
      	if count > 1 do fmt.println(count)
      	else do fmt.println(0)
      }
    SOLUTION
      check :: proc(count: int) {
      	if count > 1 {
      		fmt.println(count)
      	} else {
      		fmt.println(0)
      	}
      }
    SAME
  end

  def test_treats_do_as_braces_in_for
    assert_same_representation <<~SOLUTION, <<~SAME
      show :: proc(numbers: []int) {
      	for number in numbers do fmt.println(number)
      }
    SOLUTION
      show :: proc(numbers: []int) {
      	for number in numbers {
      		fmt.println(number)
      	}
      }
    SAME
  end

  def test_treats_do_as_braces
    assert_same_representation <<~SOLUTION, <<~SAME
      check :: proc(count: int) {
      	if count > 1 do fmt.println(count)
      }
    SOLUTION
      check :: proc(count: int) {
      	if count > 1 {
      		fmt.println(count)
      	}
      }
    SAME
  end
end
