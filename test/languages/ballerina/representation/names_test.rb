require "test_helper"

class BallerinaRepresentationNamesTest < RosettaTest
  track "ballerina"

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter {
        }

        function make() returns Counter {
            return new Counter();
        }
      SOLUTION
      placeholders: %w[Counter make],
      unchanged: %w[]
    )
  end

  def test_renames_enums
    assert_names(
      <<~SOLUTION,
        enum Colour {
            RED
        }

        function first() returns Colour {
            return RED;
        }
      SOLUTION
      placeholders: %w[Colour first],
      unchanged: %w[RED]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        function add(int left, int right) returns int {
            return left + right;
        }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[int]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        function total() returns int {
            var add = (left, right) => left + right;
            return add(1, 2);
        }
      SOLUTION
      placeholders: %w[total add left right],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        function length() returns int {
            return "abc".length();
        }
      SOLUTION
      placeholders: %w[length],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        function total(int[] items) returns int {
            int count = 0;
            foreach int item in items {
                count += item;
            }
            return count;
        }
      SOLUTION
      placeholders: %w[total items count item],
      unchanged: %w[]
    )
  end

  def test_renames_names_inside_templates
    assert_names(
      <<~SOLUTION,
        function greet(string name) returns string {
            return string `Hello, ${name}!`;
        }
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_quoted_names
    assert_names(
      <<~SOLUTION,
        function one() returns int {
            int 'limit = 1;
            return 'limit;
        }
      SOLUTION
      placeholders: %w[one limit],
      unchanged: %w[]
    )
  end

  def test_renames_record_types
    assert_names(
      <<~SOLUTION,
        type Point record {|
            int x;
        |};

        function show(Point point) {
        }
      SOLUTION
      placeholders: %w[Point show point],
      unchanged: %w[x]
    )
  end

  def test_renames_resource_function_parameters
    assert_names(
      <<~SOLUTION,
        service / on listener {
            resource function get greeting(string name) returns string {
                return name;
            }
        }
      SOLUTION
      placeholders: %w[name],
      unchanged: %w[get greeting]
    )
  end

  def test_renames_single_lambda_parameters
    assert_names(
      <<~SOLUTION,
        function double() returns int {
            var twice = number => number * 2;
            return twice(2);
        }
      SOLUTION
      placeholders: %w[double twice number],
      unchanged: %w[]
    )
  end

  def test_renames_variables_of_array_types
    assert_names(
      <<~SOLUTION,
        function count(int[] items) returns int {
            int[] copy = items;
            return copy.length();
        }
      SOLUTION
      placeholders: %w[count items copy],
      unchanged: %w[length]
    )
  end

  def test_renames_variables_of_named_types
    assert_names(
      <<~SOLUTION,
        function first(Person person) returns string {
            Person owner = person;
            return owner.name;
        }
      SOLUTION
      placeholders: %w[first person owner],
      unchanged: %w[name]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        function double(int number) returns int {
            int total = number + number;
            return total;
        }
      SOLUTION
      placeholders: %w[double number total],
      unchanged: %w[]
    )
  end

  def test_keeps_library_calls
    assert_names(
      <<~SOLUTION,
        function show(int count) {
            io:println(count);
        }
      SOLUTION
      placeholders: %w[show count],
      unchanged: %w[io println]
    )
  end

  def test_keeps_members
    assert_names(
      <<~SOLUTION,
        function get(Point point) returns int {
            return point.x;
        }
      SOLUTION
      placeholders: %w[get point],
      unchanged: %w[x]
    )
  end

  def test_keeps_method_names
    assert_names(
      <<~SOLUTION,
        function count(string text) returns int {
            return text.length();
        }
      SOLUTION
      placeholders: %w[count text],
      unchanged: %w[length]
    )
  end

  def test_keeps_module_prefixes
    assert_names(
      <<~SOLUTION,
        import ballerina/io;

        public function main() {
            io:println(1);
        }
      SOLUTION
      placeholders: %w[main],
      unchanged: %w[io println]
    )
  end

  def test_keeps_record_fields
    assert_names(
      <<~SOLUTION,
        type Point record {|
            int x;
        |};
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[x]
    )
  end

  def test_keeps_resource_function_names
    assert_names(
      <<~SOLUTION,
        service / on listener {
            resource function get greeting() returns string {
                return "hello";
            }
        }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[get greeting]
    )
  end
end
