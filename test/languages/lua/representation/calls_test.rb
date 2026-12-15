require "test_helper"

class LuaRepresentationCallsTest < RosettaTest
  track "lua"

  def test_drops_require_without_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      require "strict"
      local limit = 4
    SOLUTION
      local limit = 4
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      local total = (1 + 2)
    SOLUTION
      local total = 1 + 2
    SAME
  end

  def test_keeps_a_method_call_apart_from_a_function_call
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local shout = text:upper()
    SOLUTION
      local shout = text.upper()
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local total = (1 + 2) * 3
    SOLUTION
      local total = 1 + 2 * 3
    DIFFERENT
  end

  def test_keeps_brackets_that_keep_the_first_value_of_a_call
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local first = (values())
    SOLUTION
      local first = values()
    DIFFERENT
  end

  def test_keeps_brackets_that_keep_the_first_vararg
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local function first(...)
        return (...)
      end
    SOLUTION
      local function first(...)
        return ...
      end
    DIFFERENT
  end

  def test_treats_a_method_as_a_function_with_self
    assert_same_representation <<~SOLUTION, <<~SAME
      function Maths:double(number) return number * 2 end
    SOLUTION
      Maths.double = function(self, number) return number * 2 end
    SAME
  end

  def test_ignores_long_string_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      local name = "you"
    SOLUTION
      local name = [==[you]==]
    SAME
  end

  def test_treats_a_call_with_a_string_as_a_call_with_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      print("hello")
    SOLUTION
      print "hello"
    SAME
  end

  def test_treats_a_call_with_a_table_as_a_call_with_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      show({1})
    SOLUTION
      show {1}
    SAME
  end
end
