require "test_helper"

class DartRepresentationRulesTest < RosettaTest
  track "dart"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      int add(int left, {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      int add(int left, int right) {
        /* The sum */
        return left + right; // done
      }
    SOLUTION
      int add(int left, int right) {
        return left + right;
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Adds two numbers.
      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SAME
  end

  def test_drops_exports
    assert_same_representation <<~SOLUTION, <<~SAME
      export 'src/maths.dart';

      int add(int left, int right) => left + right;
    SOLUTION
      int add(int left, int right) => left + right;
    SAME
  end

  def test_drops_imports_with_a_prefix
    assert_same_representation <<~SOLUTION, <<~SAME
      import 'dart:math' as math;

      int distance(int left, int right) => math.max(left, right);
    SOLUTION
      int distance(int left, int right) => math.max(left, right);
    SAME
  end

  def test_drops_imports_with_hide
    assert_same_representation <<~SOLUTION, <<~SAME
      import 'dart:math' hide min;

      int distance(int left, int right) => max(left, right);
    SOLUTION
      int distance(int left, int right) => max(left, right);
    SAME
  end

  def test_drops_imports_with_show
    assert_same_representation <<~SOLUTION, <<~SAME
      import 'dart:math' show max;

      int distance(int left, int right) => max(left, right);
    SOLUTION
      int distance(int left, int right) => max(left, right);
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import 'dart:math';

      int distance(int left, int right) => max(left, right);
    SOLUTION
      int distance(int left, int right) => max(left, right);
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      int total(int left, int right) => (left * right) + 1;
    SOLUTION
      int total(int left, int right) => left * right + 1;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      int add(int left, int right) {
        return left + right;
      }
    SOLUTION
      int add(int left,
          int right) { return left + right; }
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      int total(int left, int right) => add(left, right,);
    SOLUTION
      int total(int left, int right) => add(left, right);
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      var items = [1, 2,];
    SOLUTION
      var items = [1, 2];
    SAME
  end

  def test_keeps_arrow_bodies_apart_from_blocks
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int one() => 1;
    SOLUTION
      int one() { return 1; }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int total(int left, int right) => (left + right) * 2;
    SOLUTION
      int total(int left, int right) => left + right * 2;
    DIFFERENT
  end

  def test_keeps_compound_assignments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count, int step) {
        count = step;
      }
    SOLUTION
      void run(int count, int step) {
        count += step;
      }
    DIFFERENT
  end

  def test_keeps_for_loop_parts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(int count) {
        for (;; count++) {}
      }
    SOLUTION
      void run(int count) {
        for (count++;;) {}
      }
    DIFFERENT
  end

  def test_keeps_named_parameters_apart_from_optional_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run({int count = 1}) {}
    SOLUTION
      void run([int count = 1]) {}
    DIFFERENT
  end

  def test_keeps_required_parameters_apart_from_defaults
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run({required int count}) {}
    SOLUTION
      void run({int count = 0}) {}
    DIFFERENT
  end
end
