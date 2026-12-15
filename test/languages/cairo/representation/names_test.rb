require "test_helper"

class CairoRepresentationNamesTest < RosettaTest
  track "cairo"

  def test_renames_closure_parameters
    assert_names(
      <<~SOLUTION,
        pub fn add() -> u32 {
            let sum = |left, right| left + right;
            sum(1, 2)
        }
      SOLUTION
      placeholders: %w[add sum left right],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const LIMIT: u32 = 10;

        pub fn limit() -> u32 {
            LIMIT
        }
      SOLUTION
      placeholders: %w[LIMIT limit],
      unchanged: %w[]
    )
  end

  def test_renames_enums_and_variants
    assert_names(
      <<~SOLUTION,
        enum Color {
            Red,
            Green,
        }

        pub fn first() -> Color {
            Color::Red
        }
      SOLUTION
      placeholders: %w[Color Red Green first],
      unchanged: %w[]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        pub fn add(left: u32, right: u32) -> u32 {
            left + right
        }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[u32]
    )
  end

  def test_renames_if_let_variables
    assert_names(
      <<~SOLUTION,
        pub fn unwrap(option: Option<u32>) -> u32 {
            if let Some(value) = option {
                value
            } else {
                0
            }
        }
      SOLUTION
      placeholders: %w[unwrap option value],
      unchanged: %w[Some Option]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        pub fn len(items: Array<u32>) -> u32 {
            items.len()
        }
      SOLUTION
      placeholders: %w[len items],
      unchanged: %w[]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        pub fn double(number: u32) -> u32 {
            let total = number + number;
            total
        }
      SOLUTION
      placeholders: %w[double number total],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        pub fn total(items: Array<u32>) -> u32 {
            let mut count = 0;
            for item in items {
                count += item;
            }
            count
        }
      SOLUTION
      placeholders: %w[total items count item],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        mod shapes {
            pub fn sides() -> u32 {
                4
            }
        }
      SOLUTION
      placeholders: %w[shapes sides],
      unchanged: %w[]
    )
  end

  def test_renames_ref_parameters
    assert_names(
      <<~SOLUTION,
        pub fn clear(ref items: Array<u8>) {
            items = array![];
        }
      SOLUTION
      placeholders: %w[clear items],
      unchanged: %w[Array u8]
    )
  end

  def test_renames_structs_and_fields
    assert_names(
      <<~SOLUTION,
        struct Point {
            x: u32,
        }

        pub fn get_x(point: Point) -> u32 {
            point.x
        }
      SOLUTION
      placeholders: %w[Point x get_x point],
      unchanged: %w[u32]
    )
  end

  def test_renames_traits_and_impls
    assert_names(
      <<~SOLUTION,
        trait Shape<T> {
            fn area(self: @T) -> u32;
        }

        impl SquareShape of Shape<Square> {
            fn area(self: @Square) -> u32 {
                4
            }
        }
      SOLUTION
      placeholders: %w[Shape T area self SquareShape],
      unchanged: %w[Square]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Grid = Array<u8>;

        pub fn empty() -> Grid {
            array![]
        }
      SOLUTION
      placeholders: %w[Grid empty],
      unchanged: %w[Array u8]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        struct Wrapper<T> {
            value: T,
        }
      SOLUTION
      placeholders: %w[Wrapper T value],
      unchanged: %w[]
    )
  end

  def test_renames_variables_bound_by_field_patterns
    assert_names(
      <<~SOLUTION,
        pub fn get_x(point: Point) -> u32 {
            let Point { x: across, .. } = point;
            across
        }
      SOLUTION
      placeholders: %w[get_x point across],
      unchanged: %w[Point]
    )
  end

  def test_renames_variables_bound_by_match_arms
    assert_names(
      <<~SOLUTION,
        pub fn double(number: u32) -> u32 {
            match number {
                0 => 0,
                other => other * 2,
            }
        }
      SOLUTION
      placeholders: %w[double number other],
      unchanged: %w[]
    )
  end

  def test_renames_variables_bound_in_enum_patterns
    assert_names(
      <<~SOLUTION,
        pub fn unwrap(option: Option<u32>) -> u32 {
            match option {
                Option::Some(value) => value,
                Option::None => 0,
            }
        }
      SOLUTION
      placeholders: %w[unwrap option value],
      unchanged: %w[Some None]
    )
  end

  def test_renames_variables_in_mutable_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(pair: (u32, u32)) -> u32 {
            let (mut count, _) = pair;
            count += 1;
            count
        }
      SOLUTION
      placeholders: %w[first pair count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_slice_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(items: Span<u32>) -> u32 {
            match items {
                [head, _] => *head,
                _ => 0,
            }
        }
      SOLUTION
      placeholders: %w[first items head],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        pub fn first(pair: (u32, u32)) -> u32 {
            let (left, right) = pair;
            left + right
        }
      SOLUTION
      placeholders: %w[first pair left right],
      unchanged: %w[]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        pub fn first(items: Array<u32>) -> u32 {
            let mut copy = array![];
            copy.append(1);
            1
        }
      SOLUTION
      placeholders: %w[first items copy],
      unchanged: %w[append]
    )
  end

  def test_keeps_library_paths
    assert_names(
      <<~SOLUTION,
        pub fn cube(number: u32) -> u32 {
            core::num::traits::Pow::pow(number, 3)
        }
      SOLUTION
      placeholders: %w[cube number],
      unchanged: %w[core num traits Pow pow]
    )
  end

  def test_keeps_variants_in_patterns
    assert_names(
      <<~SOLUTION,
        pub fn unwrap(result: Result<u32, u32>) -> u32 {
            match result {
                Ok(value) => value,
                Err(_) => 0,
            }
        }
      SOLUTION
      placeholders: %w[unwrap result value],
      unchanged: %w[Ok Err]
    )
  end

  def test_keeps_the_trait_of_an_impl
    assert_names(
      <<~SOLUTION,
        impl Doubler of Into<u32, u64> {
            fn into(self: u32) -> u64 {
                2
            }
        }
      SOLUTION
      placeholders: %w[Doubler into self],
      unchanged: %w[Into]
    )
  end
end
