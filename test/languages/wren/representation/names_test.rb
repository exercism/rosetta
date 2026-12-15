require "test_helper"

class WrenRepresentationNamesTest < RosettaTest
  track "wren"

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        var count = 1
        System.print(count)
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[System print]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for (item in items) {
          System.print(item)
        }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[System print]
    )
  end

  def test_renames_closure_parameters
    assert_names(
      <<~SOLUTION,
        var double = Fn.new {|value| value * 2 }
      SOLUTION
      placeholders: %w[double value],
      unchanged: %w[Fn new]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter {}
        var counter = Counter.new()
      SOLUTION
      placeholders: %w[Counter counter],
      unchanged: %w[new]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Greeter {
          greet() { 1 }
        }
      SOLUTION
      placeholders: %w[Greeter greet],
      unchanged: []
    )
  end

  def test_renames_static_methods
    assert_names(
      <<~SOLUTION,
        class Greeter {
          static greet() { 1 }
        }
      SOLUTION
      placeholders: %w[Greeter greet],
      unchanged: []
    )
  end

  def test_renames_methods_where_they_are_called
    assert_names(
      <<~SOLUTION,
        class Box {
          size { 1 }
        }
        var result = Box.new().size
      SOLUTION
      placeholders: %w[Box size result],
      unchanged: %w[new]
    )
  end

  def test_renames_getters
    assert_names(
      <<~SOLUTION,
        class Box {
          size { 1 }
        }
      SOLUTION
      placeholders: %w[Box size],
      unchanged: []
    )
  end

  def test_renames_setters
    assert_names(
      <<~SOLUTION,
        class Box {
          size=(value) { _size = value }
        }
      SOLUTION
      placeholders: %w[Box size value _size],
      unchanged: []
    )
  end

  def test_renames_constructors
    assert_names(
      <<~SOLUTION,
        class Box {
          construct make(size) { _size = size }
        }
      SOLUTION
      placeholders: %w[Box make size _size],
      unchanged: []
    )
  end

  def test_renames_constructors_named_new
    assert_names(
      <<~SOLUTION,
        class Box {
          construct new() { _size = 1 }
        }
      SOLUTION
      placeholders: %w[Box new _size],
      unchanged: []
    )
  end

  def test_renames_static_methods_named_new
    assert_names(
      <<~SOLUTION,
        class Box {
          static new() { 1 }
        }
      SOLUTION
      placeholders: %w[Box new],
      unchanged: []
    )
  end

  def test_renames_methods_named_like_core_ones
    assert_names(
      <<~SOLUTION,
        class Box {
          toString { "box" }
        }
      SOLUTION
      placeholders: %w[Box toString],
      unchanged: []
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        class Maths {
          static add(left, right) { left + right }
        }
      SOLUTION
      placeholders: %w[Maths add left right],
      unchanged: []
    )
  end

  def test_renames_operator_parameters
    assert_names(
      <<~SOLUTION,
        class Box {
          +(other) { other }
        }
      SOLUTION
      placeholders: %w[Box other],
      unchanged: []
    )
  end

  def test_renames_subscript_parameters
    assert_names(
      <<~SOLUTION,
        class Box {
          [index] { index }
        }
      SOLUTION
      placeholders: %w[Box index],
      unchanged: []
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        class Box {
          size { _size }
          grow() { _size = 1 }
        }
      SOLUTION
      placeholders: %w[Box size _size grow],
      unchanged: []
    )
  end

  def test_renames_static_fields
    assert_names(
      <<~SOLUTION,
        class Box {
          static grow() { __size = 1 }
        }
      SOLUTION
      placeholders: %w[Box grow __size],
      unchanged: []
    )
  end

  def test_keeps_core_classes
    assert_names(
      <<~SOLUTION,
        System.print(1)
      SOLUTION
      placeholders: [],
      unchanged: %w[System print]
    )
  end

  def test_keeps_methods_of_other_values
    assert_names(
      <<~SOLUTION,
        var doubled = items.map {|item| item * 2 }
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end
end
