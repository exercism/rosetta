require "test_helper"

class CFMLRepresentationNamesTest < RosettaTest
  track "cfml"

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        function double(number) {
            return number * 2;
        }
      SOLUTION
      placeholders: %w[double number],
      unchanged: []
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        function double(number) {
            return number * 2;
        }
      SOLUTION
      placeholders: %w[double number],
      unchanged: []
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        function greet(name = "you") {
            return name;
        }
      SOLUTION
      placeholders: %w[greet name],
      unchanged: []
    )
  end

  def test_renames_var_declarations
    assert_names(
      <<~SOLUTION,
        function double(number) {
            var result = number * 2;
            return result;
        }
      SOLUTION
      placeholders: %w[double number result],
      unchanged: []
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        function double(number) {
            result = number * 2;
            return result;
        }
      SOLUTION
      placeholders: %w[double number result],
      unchanged: []
    )
  end

  def test_renames_local_scope_variables
    assert_names(
      <<~SOLUTION,
        function double(number) {
            local.result = number * 2;
            return local.result;
        }
      SOLUTION
      placeholders: %w[double number result],
      unchanged: %w[local]
    )
  end

  def test_renames_this_scope_variables
    assert_names(
      <<~SOLUTION,
        function double(number) {
            this.result = number * 2;
            return this.result;
        }
      SOLUTION
      placeholders: %w[double number result],
      unchanged: %w[this]
    )
  end

  def test_renames_variables_scope_variables
    assert_names(
      <<~SOLUTION,
        function double(number) {
            variables.result = number * 2;
            return variables.result;
        }
      SOLUTION
      placeholders: %w[double number result],
      unchanged: %w[variables]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        function total(items) {
            for (var item in items) {
                run(item);
            }
        }
      SOLUTION
      placeholders: %w[total items item],
      unchanged: %w[run]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        function safe() {
            try {
                run();
            } catch (any error) {
                return error.message;
            }
        }
      SOLUTION
      placeholders: %w[safe error],
      unchanged: %w[run message]
    )
  end

  def test_renames_arrow_function_parameters
    assert_names(
      <<~SOLUTION,
        doubled = items.map((item) => item * 2);
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end

  def test_renames_function_expression_parameters
    assert_names(
      <<~SOLUTION,
        doubled = items.map(function(item) { return item * 2; });
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[map]
    )
  end

  def test_keeps_built_in_functions
    assert_names(
      <<~SOLUTION,
        function shout(text) {
            return ucase(text);
        }
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[ucase]
    )
  end

  def test_keeps_methods
    assert_names(
      <<~SOLUTION,
        function size(text) {
            return text.len();
        }
      SOLUTION
      placeholders: %w[size text],
      unchanged: %w[len]
    )
  end

  def test_keeps_named_arguments
    assert_names(
      <<~SOLUTION,
        function split(text) {
            return listToArray(list = text);
        }
      SOLUTION
      placeholders: %w[split text],
      unchanged: %w[listtoarray list]
    )
  end

  def test_renames_arguments_that_name_a_parameter
    assert_names(
      <<~SOLUTION,
        function double(number) {
            return arguments.number * 2;
        }
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[arguments]
    )
  end

  def test_keeps_arguments_that_name_no_parameter
    assert_names(
      <<~SOLUTION,
        function double(number) {
            return arguments.value * 2;
        }
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[arguments value]
    )
  end
end
