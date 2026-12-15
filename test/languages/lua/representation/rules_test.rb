require "test_helper"

class LuaRepresentationRulesTest < RosettaTest
  track "lua"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      local function double(
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      --[[ The limit
      is four ]]
      local limit = 4
    SOLUTION
      local limit = 4
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 4 -- four
    SOLUTION
      local limit = 4
    SAME
  end

  def test_drops_require_in_a_local
    assert_same_representation <<~SOLUTION, <<~SAME
      local inspect = require("inspect")
      local limit = 4
    SOLUTION
      local limit = 4
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require("strict")
      local limit = 4
    SOLUTION
      local limit = 4
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 4
    SOLUTION
      local limit = 4;;
    SAME
  end

  def test_ignores_line_breaks
    assert_same_representation <<~SOLUTION, <<~SAME
      local function double(number) return number * 2 end
    SOLUTION
      local function double(number)
        return number * 2
      end
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 4
    SOLUTION
      local limit = 4;
    SAME
  end

  def test_keeps_a_local_function_apart_from_a_local_assignment
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local function double(number) return number * 2 end
    SOLUTION
      local double = function(number) return number * 2 end
    DIFFERENT
  end

  def test_keeps_attributes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local limit <const> = 4
    SOLUTION
      local limit <close> = 4
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local next = number + 1
    SOLUTION
      local next = number - 1
    DIFFERENT
  end

  def test_treats_a_function_declaration_as_an_assignment
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) return number * 2 end
    SOLUTION
      double = function(number) return number * 2 end
    SAME
  end
end
