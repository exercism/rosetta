require "test_helper"

class LuaRepresentationTablesTest < RosettaTest
  track "lua"

  def test_ignores_a_trailing_separator
    assert_same_representation <<~SOLUTION, <<~SAME
      local items = {1, 2}
    SOLUTION
      local items = {1, 2,}
    SAME
  end

  def test_ignores_the_separator_between_fields
    assert_same_representation <<~SOLUTION, <<~SAME
      local items = {1, 2, 3}
    SOLUTION
      local items = {1, 2; 3}
    SAME
  end

  def test_keeps_keys_in_brackets_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local items = {[key] = 1}
    SOLUTION
      local items = {key = 1}
    DIFFERENT
  end

  def test_keeps_keys_in_brackets_apart_from_positions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local items = {[1] = 2}
    SOLUTION
      local items = {1, 2}
    DIFFERENT
  end

  def test_keeps_keys_in_brackets
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      local counter = { [key] = 0 }
    SOLUTION
      (chunk
        (variable_declaration local
          (assignment_statement
            (variable_list PLACEHOLDER_1)
            (expression_list
              (table_constructor
                (keyed_field key 0))))))

      PLACEHOLDER_1: counter
    REPRESENTATION
  end

  def test_treats_a_function_on_a_table_as_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      function Maths.double(number) return number * 2 end
    SOLUTION
      Maths.double = function(number) return number * 2 end
    SAME
  end
end
