require "test_helper"

class GleamRepresentationNamesTest < RosettaTest
  track "gleam"

  def test_renames_anonymous_function_parameters
    assert_names(
      <<~SOLUTION,
        pub fn doubler() {
          fn(number) { number * 2 }
        }
      SOLUTION
      placeholders: %w[doubler number],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const limit = 4

        pub fn full(count: Int) -> Bool {
          count == limit
        }
      SOLUTION
      placeholders: %w[limit full count],
      unchanged: %w[Int Bool]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        pub fn double(number: Int) -> Int {
          number * 2
        }
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[Int]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        pub type Size =
          Int
      SOLUTION
      placeholders: %w[Size],
      unchanged: %w[Int]
    )
  end

  def test_renames_types_and_constructors
    assert_names(
      <<~SOLUTION,
        pub type Shape {
          Circle(Float)
        }
      SOLUTION
      placeholders: %w[Shape Circle],
      unchanged: %w[Float]
    )
  end

  def test_renames_variables_in_as_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(items: List(Int)) -> List(Int) {
          case items {
            [_] as whole -> whole
            _ -> []
          }
        }
      SOLUTION
      placeholders: %w[first items whole],
      unchanged: %w[List Int]
    )
  end

  def test_renames_variables_in_case_clauses
    assert_names(
      <<~SOLUTION,
        pub fn unwrap(result: Result(Int, Nil)) -> Int {
          case result {
            Ok(value) -> value
            Error(_) -> 0
          }
        }
      SOLUTION
      placeholders: %w[unwrap result value],
      unchanged: %w[Result Int Nil]
    )
  end

  def test_renames_variables_in_list_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(items: List(Int)) -> Int {
          let assert [head, ..rest] = items
          head
        }
      SOLUTION
      placeholders: %w[first items head rest],
      unchanged: %w[List Int]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(pair: #(Int, Int)) -> Int {
          let #(left, right) = pair
          left
        }
      SOLUTION
      placeholders: %w[first pair left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_variables_in_use
    assert_names(
      <<~SOLUTION,
        pub fn run(items: List(Int)) -> Int {
          use item <- list.map(items)
          item
        }
      SOLUTION
      placeholders: %w[run items item],
      unchanged: %w[List Int list]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        pub fn double(number: Int) -> Int {
          let twice = number * 2
          twice
        }
      SOLUTION
      placeholders: %w[double number twice],
      unchanged: %w[Int]
    )
  end

  def test_renames_fields_where_they_are_read
    assert_names(
      <<~SOLUTION,
        pub type Point {
          Place(horizontal: Int)
        }

        pub fn read(point: Point) -> Int {
          point.horizontal
        }
      SOLUTION
      placeholders: %w[Point Place horizontal read point],
      unchanged: %w[Int]
    )
  end

  def test_renames_external_functions
    assert_names(
      <<~SOLUTION,
        @external(erlang, "os", "timestamp")
        fn now() -> Int
      SOLUTION
      placeholders: %w[now],
      unchanged: %w[external erlang os timestamp Int]
    )
  end

  def test_renames_the_parameter_not_the_label
    assert_names(
      <<~SOLUTION,
        pub fn area(with width: Int) -> Int {
          width * 2
        }
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[with Int]
    )
  end

  def test_keeps_the_module_in_a_constructor_pattern
    assert_names(
      <<~SOLUTION,
        pub fn unwrap(maybe: option.Option(Int)) -> Int {
          case maybe {
            option.Some(value) -> value
            option.None -> 0
          }
        }
      SOLUTION
      placeholders: %w[unwrap maybe value],
      unchanged: %w[option Option Some None Int]
    )
  end

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn twice(n: Int) -> Int {
        n * 2
      }
    SAME
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        pub fn count(items: List(Int)) -> Int {
          list.length(items)
        }
      SOLUTION
      placeholders: %w[count items],
      unchanged: %w[list length List Int]
    )
  end

  def test_keeps_type_variables
    assert_names(
      <<~SOLUTION,
        pub fn same(value: a) -> a {
          value
        }
      SOLUTION
      placeholders: %w[same value],
      unchanged: %w[a]
    )
  end

  def test_keeps_function_labels
    assert_names(
      <<~SOLUTION,
        pub fn greet(name person: String) -> String {
          person
        }
      SOLUTION
      placeholders: %w[greet person],
      unchanged: %w[name String]
    )
  end
end
