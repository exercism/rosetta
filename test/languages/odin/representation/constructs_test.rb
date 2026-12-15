require "test_helper"

class OdinRepresentationConstructsTest < RosettaTest
  track "odin"

  def test_keeps_assignments_apart_from_declarations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc() {
      	count = 1
      }
    SOLUTION
      run :: proc() {
      	count := 1
      }
    DIFFERENT
  end

  def test_keeps_constants_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc() {
      	count: int = 1
      }
    SOLUTION
      run :: proc() {
      	count: int : 1
      }
    DIFFERENT
  end

  def test_keeps_dereferences_apart_from_pointer_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc(pointer: ^int) -> int {
      	value := pointer^
      	return value
      }
    SOLUTION
      run :: proc(pointer: ^int) -> int {
      	value: ^pointer
      	return value
      }
    DIFFERENT
  end

  def test_keeps_dynamic_arrays_apart_from_slices
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc() {
      	numbers: [dynamic]int
      }
    SOLUTION
      run :: proc() {
      	numbers: []int
      }
    DIFFERENT
  end

  def test_keeps_enum_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Colour :: enum { Red, Blue }

      paint :: proc() -> Colour {
      	return .Red
      }
    SOLUTION
      Colour :: enum { Red, Blue }

      paint :: proc() -> Colour {
      	return .Blue
      }
    DIFFERENT
  end

  def test_keeps_named_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc() {
      	total(count = 1)
      }
    SOLUTION
      run :: proc() {
      	total(count, 1)
      }
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next :: proc(number: int) -> int {
      	return number + 1
      }
    SOLUTION
      next :: proc(number: int) -> int {
      	return number - 1
      }
    DIFFERENT
  end

  def test_keeps_references_apart_from_copies_in_loops
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc(numbers: []int) {
      	for &number in numbers {}
      }
    SOLUTION
      run :: proc(numbers: []int) {
      	for number in numbers {}
      }
    DIFFERENT
  end

  def test_keeps_shared_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      add :: proc(left, right: int) {}
    SOLUTION
      add :: proc(left, right, int) {}
    DIFFERENT
  end

  def test_keeps_slice_ends_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      tail :: proc(numbers: []int) -> []int {
      	return numbers[1:]
      }
    SOLUTION
      tail :: proc(numbers: []int) -> []int {
      	return numbers[:1]
      }
    DIFFERENT
  end

  def test_keeps_switch_case_lists_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc(value: int) {
      	switch value {
      	case first: second()
      	}
      }
    SOLUTION
      run :: proc(value: int) {
      	switch value {
      	case first, second():
      	}
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run :: proc() {
      	for index := 0; ; {}
      }
    SOLUTION
      run :: proc() {
      	for ; ; index := 0 {}
      }
    DIFFERENT
  end

  def test_keeps_type_assertions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      read :: proc(value: any) -> int {
      	return value.(int)
      }
    SOLUTION
      read :: proc(value: any) -> int {
      	return value.?
      }
    DIFFERENT
  end

  def test_keeps_when_apart_from_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pick :: proc(left, right: int) -> int {
      	return left when ODIN_DEBUG else right
      }
    SOLUTION
      pick :: proc(left, right: int) -> int {
      	return left if ODIN_DEBUG else right
      }
    DIFFERENT
  end
end
