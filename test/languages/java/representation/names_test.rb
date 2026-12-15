require "test_helper"

class JavaRepresentationNamesTest < RosettaTest
  track "java"

  def test_gives_one_placeholder_to_a_name_used_twice
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          int first(int width) { return width; }
          int second(int width) { return width; }
      }
    SOLUTION
      class Shape {
          int first(int width) { return width; }
          int second(int height) { return height; }
      }
    DIFFERENT
  end

  def test_keeps_fields_apart_from_parameters_with_the_same_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Counter {
          int total;
          Counter(int total) { this.total = total; }
      }
    SOLUTION
      class Counter {
          int total;
          Counter(int total) { this.total = this.total; }
      }
    DIFFERENT
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run() {
                int value = Math.max(1, 2);
                System.out.println(String.valueOf(value));
            }
        }
      SOLUTION
      placeholders: %w[Shape run value],
      unchanged: %w[Math max System out println String valueOf]
    )
  end

  def test_keeps_other_package_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          example.Item item;
      }
    SOLUTION
      class Shape {
          Item item;
      }
    DIFFERENT
  end

  def test_renames_a_single_lambda_parameter
    assert_names(
      <<~SOLUTION,
        class Shape {
            Function<Integer, Integer> twice = value -> value * 2;
        }
      SOLUTION
      placeholders: %w[Shape twice value],
      unchanged: %w[Function Integer]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter {
            Counter next() { return new Counter(); }
        }
      SOLUTION
      placeholders: %w[Counter next],
      unchanged: %w[]
    )
  end

  def test_renames_enums_and_constants
    assert_names(
      <<~SOLUTION,
        enum Color {
            RED, GREEN
        }
      SOLUTION
      placeholders: %w[Color RED GREEN],
      unchanged: %w[]
    )
  end

  def test_renames_every_use_of_a_name
    assert_names(
      <<~SOLUTION,
        class Counter {
            static int next() { return 1; }
            int twice() { return Counter.next() + this.next(); }
        }
      SOLUTION
      placeholders: %w[Counter next twice],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run() {
                try { work(); } catch (Exception error) { report(error); }
            }
        }
      SOLUTION
      placeholders: %w[Shape run error],
      unchanged: %w[work report Exception]
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
            private int count = 0;
            int next() { return ++count; }
        }
      SOLUTION
      placeholders: %w[Counter count next],
      unchanged: %w[]
    )
  end

  def test_renames_instanceof_variables
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run(Object shape) {
                if (shape instanceof Circle circle) { work(circle); }
            }
        }
      SOLUTION
      placeholders: %w[Shape run shape circle],
      unchanged: %w[work Circle Object]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        interface Shape {
            Shape copy();
        }
      SOLUTION
      placeholders: %w[Shape copy],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run() {
                outer: for (;;) { break outer; }
            }
        }
      SOLUTION
      placeholders: %w[Shape run outer],
      unchanged: %w[]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        class Shape {
            BinaryOperator<Integer> sum = (left, right) -> left + right;
        }
      SOLUTION
      placeholders: %w[Shape sum left right],
      unchanged: %w[BinaryOperator Integer]
    )
  end

  def test_renames_library_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        class WordFilter {
            List<String> filter(List<String> words) {
                return words.stream().filter(word -> !word.isEmpty()).toList();
            }
        }
      SOLUTION
      placeholders: %w[WordFilter filter words word],
      unchanged: %w[List String stream isEmpty toList]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        class Shape {
            int area() {
                int width = 2;
                var height = 3;
                return width * height;
            }
        }
      SOLUTION
      placeholders: %w[Shape area width height],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run(List<Integer> items) {
                for (int item : items) { work(item); }
            }
        }
      SOLUTION
      placeholders: %w[Shape run items item],
      unchanged: %w[work List Integer]
    )
  end

  def test_renames_main_and_to_string
    assert_names(
      <<~SOLUTION,
        class Shape {
            public static void main(String[] args) { }
            public String toString() { return ""; }
        }
      SOLUTION
      placeholders: %w[Shape main args toString],
      unchanged: %w[]
    )
  end

  def test_renames_method_references
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run() { work(this::helper); }
            void helper() { }
        }
      SOLUTION
      placeholders: %w[Shape run helper],
      unchanged: %w[work]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Shape {
            int area(int width) { return width * width; }
            int double_area(int width) { return 2 * area(width); }
        }
      SOLUTION
      placeholders: %w[Shape area width double_area],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        class Shape {
            int area(int width, int height) { return width * height; }
        }
      SOLUTION
      placeholders: %w[Shape area width height],
      unchanged: %w[]
    )
  end

  def test_renames_records_and_components
    assert_names(
      <<~SOLUTION,
        record Point(int x, int y) {
        }
      SOLUTION
      placeholders: %w[Point x y],
      unchanged: %w[]
    )
  end

  def test_renames_try_resources
    assert_names(
      <<~SOLUTION,
        class Shape {
            void run() {
                try (var reader = open()) { work(reader); }
            }
        }
      SOLUTION
      placeholders: %w[Shape run reader],
      unchanged: %w[open work]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        class Box<T> {
            T value;
        }
      SOLUTION
      placeholders: %w[Box T value],
      unchanged: %w[]
    )
  end

  def test_renames_typed_lambda_parameters
    assert_names(
      <<~SOLUTION,
        class Shape {
            Function<Integer, Integer> twice = (Integer value) -> value * 2;
        }
      SOLUTION
      placeholders: %w[Shape twice value],
      unchanged: %w[Function Integer]
    )
  end

  def test_renames_varargs_parameters
    assert_names(
      <<~SOLUTION,
        class Shape {
            int total(int... sizes) { return sizes.length; }
        }
      SOLUTION
      placeholders: %w[Shape total sizes],
      unchanged: %w[length]
    )
  end

  def test_tells_fields_apart_by_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shape {
          int width;
          int area(Shape other) { return other.width; }
      }
    SOLUTION
      class Shape {
          int width;
          int area(Shape other) { return other.height; }
      }
    DIFFERENT
  end
end
