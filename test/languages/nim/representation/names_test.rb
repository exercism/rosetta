require "test_helper"

class NimRepresentationNamesTest < RosettaTest
  track "nim"

  def test_keeps_library_calls_after_imports
    assert_names(
      <<~SOLUTION,
        import strutils
        let shout = "a".toUpper
      SOLUTION
      placeholders: %w[shout],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_library_fields
    assert_names(
      <<~SOLUTION,
        proc size(items: seq[int]): int = items.len
      SOLUTION
      placeholders: %w[size items],
      unchanged: %w[len]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        echo toUpper("a")
      SOLUTION
      placeholders: %w[],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        echo undefined
      SOLUTION
      placeholders: %w[],
      unchanged: %w[undefined]
    )
  end

  def test_keeps_operators_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        proc `+`(left, right: Point): Point = left
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[+]
    )
  end

  def test_renames_converters
    assert_names(
      <<~SOLUTION,
        converter toInt(digit: Digit): int = 1
      SOLUTION
      placeholders: %w[toint digit],
      unchanged: %w[]
    )
  end

  def test_renames_enum_values
    assert_names(
      <<~SOLUTION,
        type Color = enum red, green = 2
        echo red
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: %w[]
    )
  end

  def test_renames_exported_names
    assert_names(
      <<~SOLUTION,
        proc add*(left, right: int): int = left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        type Point = object
          row, column*: int
        let origin = Point(row: 0, column: 0)
        echo origin.row
      SOLUTION
      placeholders: %w[Point row column origin],
      unchanged: %w[]
    )
  end

  def test_renames_funcs
    assert_names(
      <<~SOLUTION,
        func area(width: int): int = width * width
        echo area(2)
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[]
    )
  end

  def test_renames_generic_parameters
    assert_names(
      <<~SOLUTION,
        proc first[T](items: seq[T]): T = items[0]
      SOLUTION
      placeholders: %w[first T items],
      unchanged: %w[]
    )
  end

  def test_renames_iterators
    assert_names(
      <<~SOLUTION,
        iterator countdown(start: int): int = yield start
        for step in countdown(3): echo step
      SOLUTION
      placeholders: %w[countdown start step],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        proc sum(items: seq[int]): int = items.sum
      SOLUTION
      placeholders: %w[sum items],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for index, item in pairs(items): echo index, item
      SOLUTION
      placeholders: %w[index item],
      unchanged: %w[]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        macro build(body: untyped): untyped = body
        build(1)
      SOLUTION
      placeholders: %w[build body],
      unchanged: %w[]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        method area(shape: Shape): int = 1
        echo area(Shape())
      SOLUTION
      placeholders: %w[area shape],
      unchanged: %w[]
    )
  end

  def test_renames_named_arguments
    assert_names(
      <<~SOLUTION,
        proc greet(name: string): string = name
        echo greet(name = "Ann")
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_names_before_dots_in_format_strings
    assert_names(
      <<~SOLUTION,
        proc describe(items: seq[int]): string = fmt"Has {items.len} items"
      SOLUTION
      placeholders: %w[describe items],
      unchanged: %w[]
    )
  end

  def test_renames_names_in_format_strings
    assert_names(
      <<~SOLUTION,
        proc greet(name: string): string = fmt"Hello, {name}!"
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_names_in_tuples
    assert_names(
      <<~SOLUTION,
        let (left, right) = pair
        echo left
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        proc greet(name: string): string = name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_procs
    assert_names(
      <<~SOLUTION,
        proc add(left, right: int): int = left + right
        echo add(1, 2)
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_templates
    assert_names(
      <<~SOLUTION,
        template check(condition: bool) = discard
        check(true)
      SOLUTION
      placeholders: %w[check condition],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type Point = object
          row: int
        let origin = Point(row: 0)
      SOLUTION
      placeholders: %w[Point row origin],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        let count = 1
        var total = count
        const limit = 2
      SOLUTION
      placeholders: %w[count total limit],
      unchanged: %w[]
    )
  end
end
