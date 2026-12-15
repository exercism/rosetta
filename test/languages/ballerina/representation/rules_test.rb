require "test_helper"

class BallerinaRepresentationRulesTest < RosettaTest
  track "ballerina"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      function add(int left, int right) returns int {
          return left + right; // the sum
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers.
      function add(int left, int right) returns int {
          return left + right;
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import ballerina/log;
      import ballerina/http as web;

      public function main() {
      }
    SOLUTION
      public function main() {
      }
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      function price() returns float {
          return 1e3;
      }
    SOLUTION
      function price() returns float {
          return 1000.0;
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(int left, int right) returns int {
          return left + right;
      }
    SOLUTION
      function add(int left,
              int right) returns int
      {
        return   left+right ;
      }
    SAME
  end

  def test_ignores_quotes_before_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function show() {
          io:'println(1);
      }
    SOLUTION
      function show() {
          io:println(1);
      }
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      function price() returns float {
          return 1.50;
      }
    SOLUTION
      function price() returns float {
          return 1.5;
      }
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function scale(int left, int right) returns int {
          return (left + right) * left;
      }
    SOLUTION
      function scale(int left, int right) returns int {
          return left + right * left;
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_only_group
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function add(int left, int right) returns int {
          return (left + right);
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    DIFFERENT
  end

  def test_keeps_digits_of_floats_with_suffixes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function price() returns decimal {
          return 1.50d;
      }
    SOLUTION
      function price() returns decimal {
          return 1.5d;
      }
    DIFFERENT
  end

  def test_keeps_floats_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function price() returns float {
          return 1.5;
      }
    SOLUTION
      function price() returns float {
          return 1.6;
      }
    DIFFERENT
  end

  def test_keeps_integer_bases_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function total() returns int {
          return 0x1F;
      }
    SOLUTION
      function total() returns int {
          return 31;
      }
    DIFFERENT
  end

  def test_keeps_string_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      function greeting() returns string {
          return "a\tb";
      }
    SOLUTION
      function greeting() returns string {
          return "a	b";
      }
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function greeting() returns string {
          return "hello";
      }
    SOLUTION
      function greeting() returns string {
          return "goodbye";
      }
    DIFFERENT
  end

  def test_keeps_template_text_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function greet(string name) returns string {
          return string `Hello, ${name}!`;
      }
    SOLUTION
      function greet(string name) returns string {
          return string `Hi, ${name}!`;
      }
    DIFFERENT
  end

  def test_keeps_templates_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function greeting() returns string {
          return string `hello`;
      }
    SOLUTION
      function greeting() returns string {
          return "hello";
      }
    DIFFERENT
  end

  def test_keeps_uses_of_names_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function total(int left, int right) returns int {
          int sum = left + right;
          return sum;
      }
    SOLUTION
      function total(int left, int right) returns int {
          int sum = left + left;
          return sum;
      }
    DIFFERENT
  end
end
