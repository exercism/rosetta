require "test_helper"

class DartRepresentationNamesTest < RosettaTest
  track "dart"

  def test_renames_classes_and_type_parameters
    assert_names(
      <<~SOLUTION,
        class Box<Item> {}
      SOLUTION
      placeholders: %w[Box Item],
      unchanged: %w[]
    )
  end

  def test_renames_const_constructors
    assert_names(
      <<~SOLUTION,
        class Point {
          final int left;
          const Point(this.left);
        }
      SOLUTION
      placeholders: %w[Point left],
      unchanged: %w[int]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        void run() {
          var (left, right) = (1, 2);
        }
      SOLUTION
      placeholders: %w[run left right],
      unchanged: %w[]
    )
  end

  def test_renames_enums_and_values
    assert_names(
      <<~SOLUTION,
        enum Color { red, green }
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        void run() {
          try {} catch (error, trace) {}
        }
      SOLUTION
      placeholders: %w[run error trace],
      unchanged: %w[]
    )
  end

  def test_renames_extensions
    assert_names(
      <<~SOLUTION,
        extension Doubler on int {}
      SOLUTION
      placeholders: %w[Doubler],
      unchanged: %w[int]
    )
  end

  def test_renames_factory_constructors
    assert_names(
      <<~SOLUTION,
        class Counter {
          factory Counter.make() => Counter();
        }
      SOLUTION
      placeholders: %w[Counter make],
      unchanged: %w[]
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
          final int count;
          Counter(this.count);
        }
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[int]
    )
  end

  def test_renames_function_type_parameters
    assert_names(
      <<~SOLUTION,
        void run(int Function(int total) callback) {}
      SOLUTION
      placeholders: %w[run total callback],
      unchanged: %w[int]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        int add(int left, int right) => left + right;
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[int]
    )
  end

  def test_renames_getters
    assert_names(
      <<~SOLUTION,
        class Counter {
          int get twice => 2;
        }
      SOLUTION
      placeholders: %w[Counter twice],
      unchanged: %w[int]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        void run() {
          outer: while (true) {
            break outer;
          }
        }
      SOLUTION
      placeholders: %w[run outer],
      unchanged: %w[]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        var doubled = items.map((item) => item * 2);
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        void run(List<int> items) {
          for (final item in items) {}
        }
      SOLUTION
      placeholders: %w[run items item],
      unchanged: %w[List int]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Shape {
          int area() => 1;
        }
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[int]
    )
  end

  def test_renames_mixins
    assert_names(
      <<~SOLUTION,
        mixin Walker on Animal {}
      SOLUTION
      placeholders: %w[Walker],
      unchanged: %w[Animal]
    )
  end

  def test_renames_named_constructors
    assert_names(
      <<~SOLUTION,
        class Counter {
          Counter.start();
        }
      SOLUTION
      placeholders: %w[Counter start],
      unchanged: %w[]
    )
  end

  def test_renames_named_parameters
    assert_names(
      <<~SOLUTION,
        void run({required int count, int step = 0}) {}
      SOLUTION
      placeholders: %w[run count step],
      unchanged: %w[int]
    )
  end

  def test_renames_names_in_interpolations
    assert_names(
      <<~SOLUTION,
        void run(int total) {
          print('$total');
        }
      SOLUTION
      placeholders: %w[run total],
      unchanged: %w[print]
    )
  end

  def test_renames_pattern_variables_in_loops
    assert_names(
      <<~SOLUTION,
        void run(List<(int, int)> pairs) {
          for (final (left, right) in pairs) {}
        }
      SOLUTION
      placeholders: %w[run pairs left right],
      unchanged: %w[List int]
    )
  end

  def test_renames_record_field_names
    assert_names(
      <<~SOLUTION,
        ({int moves}) run() => (moves: 1);
      SOLUTION
      placeholders: %w[moves run],
      unchanged: %w[int]
    )
  end

  def test_renames_setters
    assert_names(
      <<~SOLUTION,
        class Counter {
          set value(int next) {}
        }
      SOLUTION
      placeholders: %w[Counter value next],
      unchanged: %w[int]
    )
  end

  def test_renames_static_constants
    assert_names(
      <<~SOLUTION,
        class Counter {
          static const limit = 1;
        }
      SOLUTION
      placeholders: %w[Counter limit],
      unchanged: %w[]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        typedef Grid = List<List<int>>;
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[List int]
    )
  end

  def test_renames_variables_in_switch_patterns
    assert_names(
      <<~SOLUTION,
        void run(List<int> items) {
          switch (items) {
            case [int first]:
              break;
          }
        }
      SOLUTION
      placeholders: %w[run items first],
      unchanged: %w[List int]
    )
  end

  def test_renames_variables_named_like_keywords
    assert_names(
      <<~SOLUTION,
        var set = <int>{};
      SOLUTION
      placeholders: %w[set],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        void run() {
          var count = 1;
          final total = 2;
          int step = 3;
        }
      SOLUTION
      placeholders: %w[run count total step],
      unchanged: %w[int]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        int best(List<int> items) => items.first;
      SOLUTION
      placeholders: %w[best items],
      unchanged: %w[List int first]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        int length(String text) => text.length;
      SOLUTION
      placeholders: %w[length text],
      unchanged: %w[String int]
    )
  end
end
