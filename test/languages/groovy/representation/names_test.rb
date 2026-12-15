require "test_helper"

class GroovyRepresentationNamesTest < RosettaTest
  track "groovy"

  def test_renames_annotation_types
    assert_names(
      <<~SOLUTION,
        @interface Marker {
        }
      SOLUTION
      placeholders: %w[Marker],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter {
            Counter next
        }
      SOLUTION
      placeholders: %w[Counter next],
      unchanged: %w[]
    )
  end

  def test_renames_closure_parameters
    assert_names(
      <<~SOLUTION,
        def add = { left, right -> left + right }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        def (first, second) = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end

  def test_renames_enums_and_constants
    assert_names(
      <<~SOLUTION,
        enum Color { RED, GREEN }
      SOLUTION
      placeholders: %w[Color RED GREEN],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        try {
            run()
        } catch (Exception error) {
            println error
        }
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run Exception println]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        interface Shape {
        }
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        outer: for (item in items) {
            break outer
        }
      SOLUTION
      placeholders: %w[outer item],
      unchanged: %w[items]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        def double = count -> count * 2
      SOLUTION
      placeholders: %w[double count],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for (item in items) {
            println item
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items println]
    )
  end

  def test_renames_methods_and_parameters
    assert_names(
      <<~SOLUTION,
        static int area(int width) {
            width * width
        }
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[int]
    )
  end

  def test_renames_records_and_components
    assert_names(
      <<~SOLUTION,
        record Point(int row, int column) {
        }
      SOLUTION
      placeholders: %w[Point row column],
      unchanged: %w[int]
    )
  end

  def test_renames_rest_destructured_variables
    assert_names(
      <<~SOLUTION,
        def (first, *others) = items
      SOLUTION
      placeholders: %w[first others],
      unchanged: %w[items]
    )
  end

  def test_renames_traits
    assert_names(
      <<~SOLUTION,
        trait Named {
        }
      SOLUTION
      placeholders: %w[Named],
      unchanged: %w[]
    )
  end

  def test_renames_try_resources
    assert_names(
      <<~SOLUTION,
        try (def reader = open()) {
            reader.read()
        }
      SOLUTION
      placeholders: %w[reader],
      unchanged: %w[open read]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        class Box<T> {
            T item
        }
      SOLUTION
      placeholders: %w[Box T item],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        def count = 0
        int total = 1, other
      SOLUTION
      placeholders: %w[count total other],
      unchanged: %w[int]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        def doubled = items.collect { it * 2 }.sum()
        println doubled
      SOLUTION
      placeholders: %w[doubled],
      unchanged: %w[items collect sum println]
    )
  end
end
