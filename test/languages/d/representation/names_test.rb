require "test_helper"

class DRepresentationNamesTest < RosettaTest
  track "d"

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        int area(int width, int height) { return width * height; }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[int]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        int total()
        {
            int sum = 0, count = 2;
            auto result = sum + count;
            return result;
        }
      SOLUTION
      placeholders: %w[total sum count result],
      unchanged: %w[int]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        enum limit = 10;
        int cap() { return limit; }
      SOLUTION
      placeholders: %w[limit cap],
      unchanged: %w[int]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        void run(int[] items)
        {
            foreach (index, item; items) {}
        }
      SOLUTION
      placeholders: %w[run items index item],
      unchanged: %w[void int]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        void run()
        {
            try { start(); } catch (Exception error) {}
        }
      SOLUTION
      placeholders: %w[run error],
      unchanged: %w[Exception start]
    )
  end

  def test_renames_variables_declared_in_conditions
    assert_names(
      <<~SOLUTION,
        void run(int[string] scores)
        {
            if (auto found = "a" in scores) {}
        }
      SOLUTION
      placeholders: %w[run scores found],
      unchanged: %w[void]
    )
  end

  def test_renames_function_literal_parameters
    assert_names(
      <<~SOLUTION,
        auto add = (left, int right) => left + right;
        auto twice = value => value * 2;
      SOLUTION
      placeholders: %w[add left right twice value],
      unchanged: %w[int]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        void run() { done: return; }
      SOLUTION
      placeholders: %w[run done],
      unchanged: %w[void]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module leap;
        bool isLeap(int year) { return year % 4 == 0; }
      SOLUTION
      placeholders: %w[leap isLeap year],
      unchanged: %w[bool int]
    )
  end

  def test_renames_nested_modules
    assert_names(
      <<~SOLUTION,
        module shop.cart;
        int total(int count) { return count; }
      SOLUTION
      placeholders: %w[shop cart total count],
      unchanged: %w[int]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter : Object
        {
            this(int start) {}
        }
      SOLUTION
      placeholders: %w[Counter start],
      unchanged: %w[Object int]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        struct Point { int left; }
        int total(Point point) { return point.left; }
      SOLUTION
      placeholders: %w[Point left total point],
      unchanged: %w[int]
    )
  end

  def test_renames_unions
    assert_names(
      <<~SOLUTION,
        union Value { int whole; float fraction; }
      SOLUTION
      placeholders: %w[Value whole fraction],
      unchanged: %w[int float]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        interface Shape { int area(); }
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[int]
    )
  end

  def test_renames_enums_and_members
    assert_names(
      <<~SOLUTION,
        enum Color { red, green = 2 }
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: []
    )
  end

  def test_renames_anonymous_enum_members
    assert_names(
      <<~SOLUTION,
        enum { small = 1, large = 2 }
      SOLUTION
      placeholders: %w[small large],
      unchanged: []
    )
  end

  def test_renames_aliases
    assert_names(
      <<~SOLUTION,
        alias Grid = int[][];
        Grid empty() { return []; }
      SOLUTION
      placeholders: %w[Grid empty],
      unchanged: %w[int]
    )
  end

  def test_renames_templates_and_parameters
    assert_names(
      <<~SOLUTION,
        Item first(Item)(Item item) { return item; }
        template Pair(Left, Right) {}
      SOLUTION
      placeholders: %w[Item first item Pair Left Right],
      unchanged: []
    )
  end

  def test_renames_mixin_templates
    assert_names(
      <<~SOLUTION,
        mixin template Counting(Item) {}
      SOLUTION
      placeholders: %w[Counting Item],
      unchanged: []
    )
  end

  def test_keeps_the_values_of_definitions
    assert_names(
      <<~SOLUTION,
        void run(int count = limit) { int total = limit; }
      SOLUTION
      placeholders: %w[run count total],
      unchanged: %w[limit]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        int run(int[] items) { return items.maxElement; }
      SOLUTION
      placeholders: %w[run items],
      unchanged: %w[maxElement]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        int sum(int value) { return value; }
        void run() { [1].sum; }
      SOLUTION
      placeholders: %w[sum value run],
      unchanged: %w[int]
    )
  end
end
