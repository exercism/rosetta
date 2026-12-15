require "test_helper"

class RustRepresentationNamesTest < RosettaTest
  track "rust"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        fn area(width: u32, height: u32) -> u32 {
            width * height
        }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[u32]
    )
  end

  def test_renames_let_variables
    assert_names(
      <<~SOLUTION,
        fn run() {
            let total = 0;
        }
      SOLUTION
      placeholders: %w[run total],
      unchanged: []
    )
  end

  def test_renames_closure_parameters
    assert_names(
      <<~SOLUTION,
        fn run() {
            let add = |left, right| left + right;
        }
      SOLUTION
      placeholders: %w[run add left right],
      unchanged: []
    )
  end

  def test_renames_reference_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            let double = |&number| number * 2;
        }
      SOLUTION
      placeholders: %w[run double number],
      unchanged: []
    )
  end

  def test_renames_for_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            for item in items {
                item;
            }
        }
      SOLUTION
      placeholders: %w[run item],
      unchanged: %w[items]
    )
  end

  def test_renames_if_let_bindings
    assert_names(
      <<~SOLUTION,
        fn run() {
            if let value = found {
                value;
            }
        }
      SOLUTION
      placeholders: %w[run value],
      unchanged: %w[found]
    )
  end

  def test_renames_match_bindings
    assert_names(
      <<~SOLUTION,
        fn run() {
            match count {
                other => other,
            };
        }
      SOLUTION
      placeholders: %w[run other],
      unchanged: %w[count]
    )
  end

  def test_renames_captured_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            match count {
                digit @ 0..=9 => digit,
                _ => 0,
            };
        }
      SOLUTION
      placeholders: %w[run digit],
      unchanged: %w[count]
    )
  end

  def test_renames_mut_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            let (mut count, _) = pair;
        }
      SOLUTION
      placeholders: %w[run count],
      unchanged: %w[pair]
    )
  end

  def test_renames_ref_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            match found {
                Some(ref name) => name,
                None => "",
            };
        }
      SOLUTION
      placeholders: %w[run name],
      unchanged: %w[found Some None]
    )
  end

  def test_renames_variables_in_slice_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            match items {
                [first, ..] => first,
                _ => 0,
            };
        }
      SOLUTION
      placeholders: %w[run first],
      unchanged: %w[items]
    )
  end

  def test_renames_variables_in_struct_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            let Point { horizontal: left, .. } = point;
        }
      SOLUTION
      placeholders: %w[run left],
      unchanged: %w[Point horizontal point]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            let (left, right) = pair;
        }
      SOLUTION
      placeholders: %w[run left right],
      unchanged: %w[pair]
    )
  end

  def test_renames_variables_in_tuple_struct_patterns
    assert_names(
      <<~SOLUTION,
        fn run() {
            if let Some(value) = found {
                value;
            }
        }
      SOLUTION
      placeholders: %w[run value],
      unchanged: %w[Some found]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        fn run() {
            'outer: loop {
                break 'outer;
            }
        }
      SOLUTION
      placeholders: %w[run outer],
      unchanged: []
    )
  end

  def test_renames_lifetimes
    assert_names(
      <<~SOLUTION,
        struct View<'text>(&'text str);
      SOLUTION
      placeholders: %w[View text],
      unchanged: %w[str]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const LIMIT: u32 = 10;
      SOLUTION
      placeholders: %w[LIMIT],
      unchanged: %w[u32]
    )
  end

  def test_renames_statics
    assert_names(
      <<~SOLUTION,
        static NAMES: [&str; 2] = ["first", "second"];
      SOLUTION
      placeholders: %w[NAMES],
      unchanged: %w[str]
    )
  end

  def test_renames_const_parameters
    assert_names(
      <<~SOLUTION,
        struct Grid<const SIZE: usize>;
      SOLUTION
      placeholders: %w[Grid SIZE],
      unchanged: %w[usize]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        struct Wrapper<Item>(Item);
      SOLUTION
      placeholders: %w[Wrapper Item],
      unchanged: []
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Grid = Vec<Vec<u8>>;
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[Vec u8]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        mod shapes {}
      SOLUTION
      placeholders: %w[shapes],
      unchanged: []
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        struct Point {
            horizontal: i32,
        }
      SOLUTION
      placeholders: %w[Point horizontal],
      unchanged: %w[i32]
    )
  end

  def test_renames_unions
    assert_names(
      <<~SOLUTION,
        union Bits {
            whole: u32,
            part: u8,
        }
      SOLUTION
      placeholders: %w[Bits whole part],
      unchanged: %w[u32 u8]
    )
  end

  def test_renames_enums_and_variants
    assert_names(
      <<~SOLUTION,
        enum Color {
            Red,
            Green,
        }
      SOLUTION
      placeholders: %w[Color Red Green],
      unchanged: []
    )
  end

  def test_renames_variants_through_their_path
    assert_names(
      <<~SOLUTION,
        enum Color {
            Red,
        }

        fn red() -> Color {
            Color::Red
        }
      SOLUTION
      placeholders: %w[Color Red red],
      unchanged: []
    )
  end

  def test_renames_a_variant_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        enum Light {
            Red,
            Green,
        }

        fn go(light: Light) -> bool {
            use Light::*;
            match light {
                Green => true,
                Red => false,
            }
        }
      SOLUTION
      placeholders: %w[Light Red Green go light],
      unchanged: %w[bool]
    )
  end

  def test_renames_fields_after_a_dot
    assert_names(
      <<~SOLUTION,
        struct Point {
            horizontal: u32,
        }

        impl Point {
            fn right(&self) -> u32 {
                self.horizontal + 1
            }
        }
      SOLUTION
      placeholders: %w[Point right horizontal],
      unchanged: %w[self u32]
    )
  end

  def test_renames_traits_and_functions
    assert_names(
      <<~SOLUTION,
        trait Shape {
            type Unit;
            fn area(&self) -> u32;
        }
      SOLUTION
      placeholders: %w[Shape Unit area],
      unchanged: %w[u32]
    )
  end

  def test_renames_trait_methods
    assert_names(
      <<~SOLUTION,
        impl Display for Point {
            fn fmt(&self, out: &mut Formatter) -> Result {
                Ok(())
            }
        }
      SOLUTION
      placeholders: %w[fmt out],
      unchanged: %w[Display Point Formatter Result Ok]
    )
  end

  def test_renames_library_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        struct Size(u32);

        impl Size {
            fn len(&self) -> u32 {
                self.0
            }
        }
      SOLUTION
      placeholders: %w[Size len],
      unchanged: %w[u32]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        fn main() {}

        impl Iterator for Counter {
            type Item = u8;
            fn next(&mut self) -> Option<u8> {
                None
            }
        }
      SOLUTION
      placeholders: %w[main next Item],
      unchanged: %w[Iterator Counter Option None]
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        fn pick() -> u8 {
            std::cmp::max(1, 2)
        }
      SOLUTION
      placeholders: %w[pick],
      unchanged: %w[std cmp max]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        fn run() {
            let largest = std::cmp::max(1, 2);
            println!("{}", largest.to_string());
        }
      SOLUTION
      placeholders: %w[run largest],
      unchanged: %w[std cmp max println to_string]
    )
  end

  def test_keeps_none_in_patterns
    assert_names(
      <<~SOLUTION,
        fn first(found: Option<u8>) -> u8 {
            match found {
                None => 0,
                _ => 1,
            }
        }
      SOLUTION
      placeholders: %w[first found],
      unchanged: %w[None]
    )
  end

  def test_keeps_variants_in_patterns
    assert_names(
      <<~SOLUTION,
        fn first(found: Result<u8, u8>) -> u8 {
            match found {
                Ok(value) => value,
                Err(_) => 0,
            }
        }
      SOLUTION
      placeholders: %w[first found value],
      unchanged: %w[Ok Err]
    )
  end

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      fn total(items: &[u32]) -> u32 {
          let mut sum = 0;
          for item in items {
              sum += item;
          }
          sum
      }
    SOLUTION
      fn add_up(numbers: &[u32]) -> u32 {
          let mut result = 0;
          for number in numbers {
              result += number;
          }
          result
      }
    SAME
  end

  def test_keeps_swapped_variants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn first(found: Result<u8, u8>) -> u8 {
          match found {
              Ok(value) => value,
              Err(_) => 0,
          }
      }
    SOLUTION
      fn first(found: Result<u8, u8>) -> u8 {
          match found {
              Err(value) => value,
              Ok(_) => 0,
          }
      }
    DIFFERENT
  end

  def test_keeps_variants_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn first(found: Ordering) -> u8 {
          match found {
              Less => 1,
              _ => 0,
          }
      }
    SOLUTION
      fn first(found: Ordering) -> u8 {
          match found {
              Greater => 1,
              _ => 0,
          }
      }
    DIFFERENT
  end
end
