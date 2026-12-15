require "test_helper"

class LuaRepresentationNamesTest < RosettaTest
  track "lua"

  def test_keeps_fields_that_are_only_read
    assert_names(
      <<~SOLUTION,
        local length = config.size
      SOLUTION
      placeholders: %w[length],
      unchanged: %w[config size]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        local doubled = string.upper(text):rep(2)
      SOLUTION
      placeholders: %w[doubled],
      unchanged: %w[string upper rep]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        local shout = string.upper(text)
      SOLUTION
      placeholders: %w[shout],
      unchanged: %w[string upper]
    )
  end

  def test_renames_anonymous_function_parameters
    assert_names(
      <<~SOLUTION,
        local double = function(number)
          return number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_fields_in_a_table_constructor
    assert_names(
      <<~SOLUTION,
        local counter = { total = 0 }
      SOLUTION
      placeholders: %w[counter total],
      unchanged: %w[]
    )
  end

  def test_renames_fields_that_are_assigned
    assert_names(
      <<~SOLUTION,
        local counter = {}
        counter.total = 0
      SOLUTION
      placeholders: %w[counter total],
      unchanged: %w[]
    )
  end

  def test_renames_functions_set_on_a_table
    assert_names(
      <<~SOLUTION,
        local Maths = {}

        function Maths.double(number)
          return number * 2
        end
      SOLUTION
      placeholders: %w[Maths double number],
      unchanged: %w[]
    )
  end

  def test_renames_global_variables
    assert_names(
      <<~SOLUTION,
        limit = 4
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        goto finish
        ::finish::
      SOLUTION
      placeholders: %w[finish],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        local upper = 1
        local shout = text:upper()
      SOLUTION
      placeholders: %w[upper shout],
      unchanged: %w[]
    )
  end

  def test_renames_local_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        local function double(number)
          return number * 2
        end
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        local limit = 4
      SOLUTION
      placeholders: %w[limit],
      unchanged: %w[]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        local Counter = {}

        function Counter:increment()
          self.count = self.count + 1
        end
      SOLUTION
      placeholders: %w[Counter increment self count],
      unchanged: %w[]
    )
  end

  def test_renames_several_variables_in_one_declaration
    assert_names(
      <<~SOLUTION,
        local left, right = 1, 2
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_the_variable_of_a_numeric_loop
    assert_names(
      <<~SOLUTION,
        for index = 1, 3 do
          print(index)
        end
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[print]
    )
  end

  def test_renames_the_variables_of_a_generic_loop
    assert_names(
      <<~SOLUTION,
        for key, value in pairs(items) do
          print(key, value)
        end
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[pairs print]
    )
  end

  def test_renames_variable_parameters
    assert_names(
      <<~SOLUTION,
        local function total(first, ...)
          return first
        end
      SOLUTION
      placeholders: %w[total first],
      unchanged: %w[]
    )
  end
end
