require "test_helper"

class JavaRepresentationRulesTest < RosettaTest
  track "java"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      class Counter {
          int next() { return 1 }
      }
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      class Counter {
          // Counts up
          /* More */
          /** Docs. */
          int next(int count) { return count + 1; /* one */ }
      }
    SOLUTION
      class Counter {
          int next(int count) { return count + 1; }
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import java.util.List;
      import static java.lang.Math.max;

      class Counter {
          List<Integer> counts;
      }
    SOLUTION
      class Counter {
          List<Integer> counts;
      }
    SAME
  end

  def test_drops_package_names_before_method_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          Object run() { return java.util.Arrays.asList(1); }
      }
    SOLUTION
      class Shape {
          Object run() { return Arrays.asList(1); }
      }
    SAME
  end

  def test_drops_package_names_before_nested_types
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          java.util.Map.Entry<String, Integer> entry;
      }
    SOLUTION
      class Shape {
          Map.Entry<String, Integer> entry;
      }
    SAME
  end

  def test_drops_package_names_before_types
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          java.util.List<String> names;
      }
    SOLUTION
      class Shape {
          List<String> names;
      }
    SAME
  end

  def test_drops_package
    assert_same_representation <<~SOLUTION, <<~SAME
      package counter;

      class Counter {
          int count;
      }
    SOLUTION
      class Counter {
          int count;
      }
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int size = 0b11; }
    SOLUTION
      class Shape { int size = 3; }
    SAME
  end

  def test_ignores_brackets_around_a_lambda_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { Function<Integer, Integer> twice = (value) -> value * 2; }
    SOLUTION
      class Shape { Function<Integer, Integer> twice = value -> value * 2; }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int size = (width * 2) + 1; }
    SOLUTION
      class Shape { int size = width * 2 + 1; }
    SAME
  end

  def test_ignores_case_of_number_suffixes
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { double size = 2D; float ratio = 1.5F; }
    SOLUTION
      class Shape { double size = 2.0d; float ratio = 1.5f; }
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { long size = 1_000L; }
    SOLUTION
      class Shape { long size = 1000L; }
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int size = 1_000; }
    SOLUTION
      class Shape { int size = 1000; }
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      class Counter {
          int next(int count) {
              return count + 1;;
          }
      }
    SOLUTION
      class Counter {
          int next(int count) {
              return count + 1;
          }
      }
    SAME
  end

  def test_ignores_escaped_apostrophes
    assert_same_representation <<~'SOLUTION', <<~SAME
      class Shape { String text = "it\'s"; }
    SOLUTION
      class Shape { String text = "it's"; }
    SAME
  end

  def test_ignores_escaped_spaces
    assert_same_representation <<~'SOLUTION', <<~SAME
      class Shape { String text = "a\sb"; }
    SOLUTION
      class Shape { String text = "a b"; }
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { double size = 1e3; }
    SOLUTION
      class Shape { double size = 1000.0; }
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { long size = 0x10L; }
    SOLUTION
      class Shape { long size = 16L; }
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int size = 0x1F; }
    SOLUTION
      class Shape { int size = 31; }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      class Counter {
      	int next(int count) {
      		return count + 1;
      	}
      }
    SOLUTION
      class Counter{int next(int count){return count+1;}}
    SAME
  end

  def test_ignores_octal_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      class Shape { String text = "\101"; }
    SOLUTION
      class Shape { String text = "A"; }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int size = 017; }
    SOLUTION
      class Shape { int size = 15; }
    SAME
  end

  def test_ignores_semicolons_after_enum_constants
    assert_same_representation <<~SOLUTION, <<~SAME
      enum Color { RED, GREEN; }
    SOLUTION
      enum Color { RED, GREEN }
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      class Shape { String text = "a\tb"; }
    SOLUTION
      class Shape { String text = "a	b"; }
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int[] sizes = {1, 2,}; }
    SOLUTION
      class Shape { int[] sizes = {1, 2}; }
    SAME
  end

  def test_ignores_trailing_commas_in_enums
    assert_same_representation <<~SOLUTION, <<~SAME
      enum Color { RED, GREEN, }
    SOLUTION
      enum Color { RED, GREEN }
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { double size = 1.50; }
    SOLUTION
      class Shape { double size = 1.5; }
    SAME
  end

  def test_ignores_unicode_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      class Shape { String text = "a\u0041"; }
    SOLUTION
      class Shape { String text = "aA"; }
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "src/main/java/Allergen.java" => <<~ALLERGEN, "src/main/java/Allergies.java" => <<~ALLERGIES }
      enum Allergen {
          EGGS, PEANUTS
      }
    ALLERGEN
      class Allergies {
          Allergen first() { return Allergen.EGGS; }
      }
    ALLERGIES
    same = { "Allergen.java" => <<~ALLERGEN, "Allergies.java" => <<~ALLERGIES }
      enum Allergen {
          EGGS, PEANUTS
      }
    ALLERGEN
      class Allergies {
          Allergen first() { return Allergen.EGGS; }
      }
    ALLERGIES
    assert_same_representation solution, same
  end

  def test_keeps_array_dimensions_of_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { void run(int[] sizes) { } }
    SOLUTION
      class Shape { void run(int[][] sizes) { } }
    DIFFERENT
  end

  def test_keeps_array_dimensions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { int[] sizes; }
    SOLUTION
      class Shape { int[][] sizes; }
    DIFFERENT
  end

  def test_keeps_brackets_around_a_typed_lambda_parameter
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { Function<Integer, Integer> twice = (Integer value) -> value * 2; }
    SOLUTION
      class Shape { Function<Integer, Integer> twice = value -> value * 2; }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { int size = width * (2 + 1); }
    SOLUTION
      class Shape { int size = width * 2 + 1; }
    DIFFERENT
  end

  def test_keeps_doubles_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { double size = 1.0; }
    SOLUTION
      class Shape { double size = 1; }
    DIFFERENT
  end

  def test_keeps_floats_apart_from_doubles
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { double size = 1.5f; }
    SOLUTION
      class Shape { double size = 1.5; }
    DIFFERENT
  end

  def test_keeps_lone_surrogate_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      class Shape { String text = "\uD83D"; }
    SOLUTION
      class Shape { String text = "\\uD83D"; }
    DIFFERENT
  end

  def test_keeps_longs_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { long size = 1L; }
    SOLUTION
      class Shape { long size = 1; }
    DIFFERENT
  end

  def test_keeps_spaces_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { String text = "a b"; }
    SOLUTION
      class Shape { String text = "ab"; }
    DIFFERENT
  end

  def test_keeps_switch_expressions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          int rate(String book) {
              return switch (book) {
                  case "Lord of the Rings" -> 5;
                  default -> -1;
              };
          }
      }
    SOLUTION
      class Shape {
          int rate(String book) {
              return switch (book) {
                  case "Lord of the Rings" -> 4;
                  default -> -1;
              };
          }
      }
    DIFFERENT
  end

  def test_keeps_text_blocks_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      class Shape {
          String text = """
              hello
              """;
      }
    SOLUTION
      class Shape {
          String text = "hello\n";
      }
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          int gap(int low, int high) { return high - low; }
      }
    SOLUTION
      class Shape {
          int gap(int low, int high) { return low - high; }
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_loop_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape { void run(int count) { for (;; count++) { } } }
    SOLUTION
      class Shape { void run(int count) { for (count++;;) { } } }
    DIFFERENT
  end

  def test_keeps_the_semicolon_before_enum_members
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum Color { RED; int size() { return 1; } }
    SOLUTION
      enum Color { RED }
    DIFFERENT
  end

  def test_splits_fields_declared_together
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape { int width, height; }
    SOLUTION
      class Shape { int width; int height; }
    SAME
  end

  def test_splits_variables_declared_together
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shape {
          void run() { int width = 1, height = 2; }
      }
    SOLUTION
      class Shape {
          void run() { int width = 1; int height = 2; }
      }
    SAME
  end
end
