require "test_helper"

class OdinRepresentationNamesTest < RosettaTest
  track "odin"

  def test_renames_the_package
    assert_names(
      <<~SOLUTION,
        package maths
      SOLUTION
      placeholders: %w[maths],
      unchanged: []
    )
  end

  def test_renames_procedures_and_parameters
    assert_names(
      <<~SOLUTION,
        add :: proc(left, right: int) -> int {
            return left + right
        }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[int]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        greet :: proc(name := "you") {
            fmt.println(name)
        }
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[fmt println]
    )
  end

  def test_renames_named_results
    assert_names(
      <<~SOLUTION,
        divide :: proc(top, bottom: int) -> (quotient: int, ok: bool) {
            return top / bottom, true
        }
      SOLUTION
      placeholders: %w[divide top bottom quotient ok],
      unchanged: %w[int bool]
    )
  end

  def test_renames_polymorphic_names
    assert_names(
      <<~SOLUTION,
        first :: proc(items: []$T) -> T {
            return items[0]
        }
      SOLUTION
      placeholders: %w[first items T],
      unchanged: []
    )
  end

  def test_renames_overloaded_procedures
    assert_names(
      <<~SOLUTION,
        area :: proc{area_circle, area_square}
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[area_circle area_square]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        LIMIT :: 10
        SIZE : int : 20
      SOLUTION
      placeholders: %w[LIMIT SIZE],
      unchanged: %w[int]
    )
  end

  def test_renames_top_level_variables
    assert_names(
      <<~SOLUTION,
        count := 0
        total: int
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        total :: proc() -> int {
            sum := 0
            copy: int
            copy = sum
            return copy
        }
      SOLUTION
      placeholders: %w[total sum copy],
      unchanged: %w[int]
    )
  end

  def test_renames_variables_from_multiple_assignment
    assert_names(
      <<~SOLUTION,
        swap :: proc() {
            first, second := 1, 2
            first, second = second, first
        }
      SOLUTION
      placeholders: %w[swap first second],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        sum :: proc(numbers: []int) -> int {
            total := 0
            for number, index in numbers {
                total += number + index
            }
            return total
        }
      SOLUTION
      placeholders: %w[sum numbers total number index],
      unchanged: %w[int]
    )
  end

  def test_renames_reference_loop_variables
    assert_names(
      <<~SOLUTION,
        zero :: proc(numbers: []int) {
            for &number in numbers {
                number = 0
            }
        }
      SOLUTION
      placeholders: %w[zero numbers number],
      unchanged: %w[int]
    )
  end

  def test_renames_if_variables
    assert_names(
      <<~SOLUTION,
        run :: proc() {
            if number, ok := parse(); ok {
                fmt.println(number)
            }
        }
      SOLUTION
      placeholders: %w[run number ok],
      unchanged: %w[parse fmt println]
    )
  end

  def test_renames_type_switch_variables
    assert_names(
      <<~SOLUTION,
        describe :: proc(shape: Shape) {
            switch value in shape {
            case int:
                fmt.println(value)
            }
        }
      SOLUTION
      placeholders: %w[describe shape value],
      unchanged: %w[Shape int]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        run :: proc() {
            outer: for {
                break outer
            }
        }
      SOLUTION
      placeholders: %w[run outer],
      unchanged: []
    )
  end

  def test_renames_structs_and_fields
    assert_names(
      <<~SOLUTION,
        Point :: struct { x, y: int }

        read :: proc(corner: Point) -> int {
            return corner.x
        }
      SOLUTION
      placeholders: %w[Point x y read corner],
      unchanged: %w[int]
    )
  end

  def test_renames_unions
    assert_names(
      <<~SOLUTION,
        Shape :: union { Circle, Square }
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[Circle Square]
    )
  end

  def test_renames_enums_and_values
    assert_names(
      <<~SOLUTION,
        Colour :: enum { Red, Blue = 2 }

        paint :: proc() -> Colour {
            return .Red
        }
      SOLUTION
      placeholders: %w[Colour Red Blue paint],
      unchanged: []
    )
  end

  def test_keeps_the_blank_identifier
    assert_names(
      <<~SOLUTION,
        count :: proc(numbers: []int) {
            for number, _ in numbers {
                fmt.println(number)
            }
        }
      SOLUTION
      placeholders: %w[count numbers number],
      unchanged: %w[_]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        shout :: proc(text: string) -> string {
            return strings.to_upper(text)
        }
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[strings to_upper]
    )
  end

  def test_keeps_import_aliases
    assert_names(
      <<~SOLUTION,
        import str "core:strings"

        shout :: proc(text: string) -> string {
            return str.to_upper(text)
        }
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[str to_upper]
    )
  end
end
