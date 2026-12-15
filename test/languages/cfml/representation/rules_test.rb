require "test_helper"

class CFMLRepresentationRulesTest < RosettaTest
  track "cfml"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      function double(number {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          // The answer
          return number * 2; /* doubled */
      }
    SOLUTION
      function double(number) {
          return number * 2;
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import com.example.Shape;
      function area(radius) {
          return radius * radius;
      }
    SOLUTION
      function area(radius) {
          return radius * radius;
      }
    SAME
  end

  def test_drops_tag_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      <!--- The answer --->
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return number * 2;
      }
    SAME
  end

  def test_ignores_case
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          return arrayLen(number);
      }
    SOLUTION
      FUNCTION DOUBLE(NUMBER) {
          RETURN ARRAYLEN(NUMBER);
      }
    SAME
  end

  def test_ignores_elseif
    assert_same_representation <<~SOLUTION, <<~SAME
      if (ready) {
          run();
      } else if (waiting) {
          stop();
      }
    SOLUTION
      if (ready) {
          run();
      } elseif (waiting) {
          stop();
      }
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          ;
          return number * 2;
      }
    SAME
  end

  def test_ignores_equals_in_structs
    assert_same_representation <<~SOLUTION, <<~SAME
      person = {name: "Rex", age: 3};
    SOLUTION
      person = {name = "Rex", age = 3};
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) { return number * 2; }
    SOLUTION
      function double(number)
      {
          return number * 2;
      }
    SAME
  end

  def test_ignores_spaces_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left, right) {
          return left + right;
      }
    SOLUTION
      function add( left , right ) {
          return left + right;
      }
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return number * 2
      }
    SAME
  end

  def test_keeps_defaults_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function greet(name = "you") {
          return name;
      }
    SOLUTION
      function greet(name) {
          return name;
      }
    DIFFERENT
  end

  def test_keeps_function_attributes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function double(number) output=false {
          return number * 2;
      }
    SOLUTION
      function double(number) output=true {
          return number * 2;
      }
    DIFFERENT
  end

  def test_keeps_parameter_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function double(numeric number) {
          return number * 2;
      }
    SOLUTION
      function double(string number) {
          return number * 2;
      }
    DIFFERENT
  end

  def test_keeps_required_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function greet(required name) {
          return name;
      }
    SOLUTION
      function greet(name) {
          return name;
      }
    DIFFERENT
  end

  def test_keeps_return_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      numeric function double(number) {
          return number * 2;
      }
    SOLUTION
      string function double(number) {
          return number * 2;
      }
    DIFFERENT
  end

  def test_keeps_var_apart_from_assignment
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function double(number) {
          var result = number * 2;
          return result;
      }
    SOLUTION
      function double(number) {
          result = number * 2;
          return result;
      }
    DIFFERENT
  end

  def test_keeps_var_in_loops
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function total(items) {
          for (var item in items) {
              run(item);
          }
      }
    SOLUTION
      function total(items) {
          for (item in items) {
              run(item);
          }
      }
    DIFFERENT
  end
end
