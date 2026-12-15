require "test_helper"

class VlangRepresentationNamesTest < RosettaTest
  track "vlang"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        fn area(width int, height int) int {
        	return width * height
        }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        fn double(count int) int {
        	total := count * 2
        	return total
        }
      SOLUTION
      placeholders: %w[double count total],
      unchanged: %w[int]
    )
  end

  def test_renames_several_variables_at_once
    assert_names(
      <<~SOLUTION,
        first, second := 1, 2
      SOLUTION
      placeholders: %w[first second],
      unchanged: []
    )
  end

  def test_renames_mutable_variables
    assert_names(
      <<~SOLUTION,
        fn count_up() int {
        	mut total := 0
        	total++
        	return total
        }
      SOLUTION
      placeholders: %w[count_up total],
      unchanged: %w[mut]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for index, item in items {
        	println(index + item)
        }
      SOLUTION
      placeholders: %w[index item],
      unchanged: %w[println]
    )
  end

  def test_renames_short_lambda_parameters
    assert_names(
      <<~SOLUTION,
        doubled := items.map(|item| item * 2)
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const max_size = 10
      SOLUTION
      placeholders: %w[max_size],
      unchanged: []
    )
  end

  def test_renames_globals
    assert_names(
      <<~SOLUTION,
        __global counter = 0
      SOLUTION
      placeholders: %w[counter],
      unchanged: []
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        outer: for {
        	break outer
        }
      SOLUTION
      placeholders: %w[outer],
      unchanged: []
    )
  end

  def test_renames_generic_types
    assert_names(
      <<~SOLUTION,
        fn first[T](items []T) T {
        	return items[0]
        }
      SOLUTION
      placeholders: %w[first T items],
      unchanged: []
    )
  end

  def test_renames_structs_and_fields
    assert_names(
      <<~SOLUTION,
        struct Point {
        	x int
        	y int
        }
      SOLUTION
      placeholders: %w[Point x y],
      unchanged: %w[int]
    )
  end

  def test_renames_methods_and_receivers
    assert_names(
      <<~SOLUTION,
        struct Point {
        	x int
        }

        fn (point Point) double() int {
        	return point.x * 2
        }
      SOLUTION
      placeholders: %w[Point x point double],
      unchanged: %w[int]
    )
  end

  def test_renames_static_methods
    assert_names(
      <<~SOLUTION,
        struct Point {
        	x int
        }

        fn Point.origin() Point {
        	return Point{ x: 0 }
        }
      SOLUTION
      placeholders: %w[Point x origin],
      unchanged: %w[int]
    )
  end

  def test_renames_enums_and_values
    assert_names(
      <<~SOLUTION,
        enum Color {
        	red
        	green
        }
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: []
    )
  end

  def test_renames_interfaces_and_methods
    assert_names(
      <<~SOLUTION,
        interface Shape {
        	area() int
        }
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[int]
    )
  end

  def test_renames_sum_types
    assert_names(
      <<~SOLUTION,
        type Shape = Circle | Square
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[Circle Square]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        fn show(count int) {
        	println(count)
        }
      SOLUTION
      placeholders: %w[show count],
      unchanged: %w[println]
    )
  end

  def test_keeps_names_from_modules
    assert_names(
      <<~SOLUTION,
        mut builder := strings.new_builder(10)
      SOLUTION
      placeholders: %w[builder],
      unchanged: %w[strings new_builder]
    )
  end

  def test_keeps_names_of_fields_that_are_read
    assert_names(
      <<~SOLUTION,
        total := point.x
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[point x]
    )
  end

  def test_keeps_the_blank_identifier
    assert_names(
      <<~SOLUTION,
        for _, item in items {
        	println(item)
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[_ println]
    )
  end

  def test_keeps_it_in_closures
    assert_names(
      <<~SOLUTION,
        big := items.filter(it > 1)
      SOLUTION
      placeholders: %w[big],
      unchanged: %w[it filter]
    )
  end
end
