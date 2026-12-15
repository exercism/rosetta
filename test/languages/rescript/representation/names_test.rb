require "test_helper"

class RescriptRepresentationNamesTest < RosettaTest
  track "rescript"

  def test_keeps_library_modules
    assert_names(
      <<~SOLUTION,
        let size = items => Array.length(items)
      SOLUTION
      placeholders: %w[size items],
      unchanged: %w[Array length]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        let biggest = Math.max
      SOLUTION
      placeholders: %w[biggest],
      unchanged: %w[Math max]
    )
  end

  def test_keeps_names_in_default_values
    assert_names(
      <<~SOLUTION,
        let area = (~width=size) => width
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[size]
    )
  end

  def test_keeps_uses_of_imports
    assert_names(
      <<~SOLUTION,
        open Belt

        let size = items => Array.length(items)
      SOLUTION
      placeholders: %w[size items],
      unchanged: %w[Array length]
    )
  end

  def test_renames_abstract_types
    assert_names(
      <<~SOLUTION,
        let show = (type item, value: item) => value
      SOLUTION
      placeholders: %w[show item value],
      unchanged: []
    )
  end

  def test_renames_constructors
    assert_names(
      <<~SOLUTION,
        type shape = Circle(float)
        let area = shape => switch shape {
        | Circle(radius) => radius *. radius
        }
      SOLUTION
      placeholders: %w[shape Circle area radius],
      unchanged: %w[float]
    )
  end

  def test_renames_exceptions
    assert_names(
      <<~SOLUTION,
        exception Oops(string)
        let fail = () => raise(Oops("bad"))
      SOLUTION
      placeholders: %w[Oops fail],
      unchanged: %w[raise string]
    )
  end

  def test_renames_externals
    assert_names(
      <<~SOLUTION,
        @val external alert: string => unit = "alert"
        let warn = () => alert("hi")
      SOLUTION
      placeholders: %w[alert warn],
      unchanged: %w[string unit]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        let add = (left, right) => left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_functor_parameters
    assert_names(
      <<~SOLUTION,
        module Make = (Item: Shape) => {
          let v = Item.area
        }
      SOLUTION
      placeholders: %w[Make Item v],
      unchanged: %w[Shape area]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        let area = (~width, ~height=1, ~depth as long) => width * height * long
      SOLUTION
      placeholders: %w[area width height depth long],
      unchanged: []
    )
  end

  def test_renames_local_values
    assert_names(
      <<~SOLUTION,
        let isLeapYear = year => {
          let divisibleBy = divisor => mod(year, divisor) == 0
          divisibleBy(4)
        }
      SOLUTION
      placeholders: %w[isLeapYear year divisibleBy divisor],
      unchanged: %w[mod]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        let show = () => for i in 0 to 3 { print(i) }
      SOLUTION
      placeholders: %w[show i],
      unchanged: %w[print]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Counter = {
          let start = 0
        }
        let first = Counter.start
      SOLUTION
      placeholders: %w[Counter start first],
      unchanged: []
    )
  end

  def test_renames_names_in_either_pattern
    assert_names(
      <<~SOLUTION,
        let describe = pair => switch pair {
        | Ok(value) | Error(value) => value
        }
      SOLUTION
      placeholders: %w[describe pair value],
      unchanged: %w[Ok Error]
    )
  end

  def test_renames_names_in_switch_cases
    assert_names(
      <<~SOLUTION,
        let describe = count => switch count {
        | number => number
        }
      SOLUTION
      placeholders: %w[describe count number],
      unchanged: []
    )
  end

  def test_renames_names_in_tuple_parameters
    assert_names(
      <<~SOLUTION,
        let add = ((left, right)) => left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_polymorphic_variants_the_solution_declares
    assert_names(
      <<~SOLUTION,
        type colour = [#red | #blue]
        let favourite: colour = #red
      SOLUTION
      placeholders: %w[colour #red #blue favourite],
      unchanged: []
    )
  end

  def test_renames_record_fields
    assert_names(
      <<~SOLUTION,
        type point = {across: int, mutable up: int}
      SOLUTION
      placeholders: %w[point across up],
      unchanged: %w[int]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        type rec tree<'a> = Leaf | Node(tree<'a>, 'a, tree<'a>)
      SOLUTION
      placeholders: %w[tree 'a Leaf Node],
      unchanged: []
    )
  end

  def test_renames_type_variables_in_annotations
    assert_names(
      <<~SOLUTION,
        let first = (items: array<'a>) => items
      SOLUTION
      placeholders: %w[first items 'a],
      unchanged: %w[array]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        type shape = Circle | Square
      SOLUTION
      placeholders: %w[shape Circle Square],
      unchanged: []
    )
  end

  def test_renames_values
    assert_names(
      <<~SOLUTION,
        let limit = 4
        let small = count => count < limit
      SOLUTION
      placeholders: %w[limit small count],
      unchanged: []
    )
  end

  def test_renames_variables_in_array_patterns
    assert_names(
      <<~SOLUTION,
        let first = items => switch items {
        | [head, tail] => head
        | _ => 0
        }
      SOLUTION
      placeholders: %w[first items head tail],
      unchanged: []
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        let keep = items => switch items {
        | Some(_) as whole => whole
        | None => None
        }
      SOLUTION
      placeholders: %w[keep items whole],
      unchanged: %w[Some None]
    )
  end

  def test_renames_variables_in_constructor_patterns
    assert_names(
      <<~SOLUTION,
        let unwrap = option => switch option {
        | Some(value) => value
        | None => 0
        }
      SOLUTION
      placeholders: %w[unwrap option value],
      unchanged: %w[Some None]
    )
  end

  def test_renames_variables_in_dict_patterns
    assert_names(
      <<~SOLUTION,
        let read = data => switch data {
        | dict{"name": name} => name
        | _ => ""
        }
      SOLUTION
      placeholders: %w[read data name],
      unchanged: []
    )
  end

  def test_renames_variables_in_exception_patterns
    assert_names(
      <<~SOLUTION,
        let safe = () => switch run() {
        | value => value
        | exception error => error
        }
      SOLUTION
      placeholders: %w[safe value error],
      unchanged: %w[run]
    )
  end

  def test_renames_variables_in_lazy_patterns
    assert_names(
      <<~SOLUTION,
        let force = delayed => switch delayed {
        | lazy value => value
        }
      SOLUTION
      placeholders: %w[force delayed value],
      unchanged: []
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        let tail = items => switch items {
        | list{head, ...rest} => rest
        | list{} => list{}
        }
      SOLUTION
      placeholders: %w[tail items head rest],
      unchanged: []
    )
  end

  def test_renames_variables_in_patterns
    assert_names(
      <<~SOLUTION,
        let (first, second) = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: []
    )
  end

  def test_renames_variables_in_record_patterns
    assert_names(
      <<~SOLUTION,
        let area = ({width, height: tall}) => width * tall
      SOLUTION
      placeholders: %w[area width tall],
      unchanged: %w[height]
    )
  end
end
