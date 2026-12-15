require "test_helper"

class GDScriptRepresentationRulesTest < RosettaTest
  track "gdscript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      func run(:
    SOLUTION
  end

  def test_ignores_and_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      var both = left && right
    SOLUTION
      var both = left and right
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      var total = (1 + 2) + 3
    SOLUTION
      var total = 1 + 2 + 3
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(left, right):
      	return left + right
    SOLUTION
      func add(left,right):


      	return   left+right
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~'SOLUTION', <<~SAME
      var total = 1 + \
      	2
    SOLUTION
      var total = 1 + 2
    SAME
  end

  def test_ignores_not_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      var opposite = !left
    SOLUTION
      var opposite = not left
    SAME
  end

  def test_ignores_or_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      var either = left || right
    SOLUTION
      var either = left or right
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      func run():
      	print(1); print(2)
    SOLUTION
      func run():
      	print(1)
      	print(2)
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      func run():
      	print(1, 2,)
    SOLUTION
      func run():
      	print(1, 2)
    SAME
  end

  def test_ignores_trailing_commas_in_dictionaries
    assert_same_representation <<~SOLUTION, <<~SAME
      var scores = {"a": 1,}
    SOLUTION
      var scores = {"a": 1}
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      var items = [1, 2,]
    SOLUTION
      var items = [1, 2]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      var count = 1;
      var total = 2;
    SOLUTION
      var count = 1
      var total = 2
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "counter.gd" => <<~COUNTER, "greeter.gd" => <<~GREETER }
      func count():
      	return 1
    COUNTER
      func greet(name):
      	return "Hello, " + name
    GREETER
    same = { "hello.gd" => <<~HELLO, "number.gd" => <<~NUMBER }
      func greet(name):
      	return "Hello, " + name
    HELLO
      func count():
      	return 1
    NUMBER
    assert_same_representation solution, same
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var both = left && right
    SOLUTION
      var both = left || right
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var total = 2 * (1 + 3)
    SOLUTION
      var total = 2 * 1 + 3
    DIFFERENT
  end

  def test_keeps_casts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func convert(value):
      	return value as int
    SOLUTION
      func convert(value):
      	return value as float
    DIFFERENT
  end

  def test_keeps_extends_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      extends Node
    SOLUTION
      extends Node2D
    DIFFERENT
  end

  def test_treats_inferred_parameter_types_as_defaults
    assert_same_representation <<~SOLUTION, <<~SAME
      func scale(factor := 2):
      	return factor
    SOLUTION
      func scale(factor = 2):
      	return factor
    SAME
  end

  def test_treats_inferred_variable_types_as_assignments
    assert_same_representation <<~SOLUTION, <<~SAME
      var count := 1
    SOLUTION
      var count = 1
    SAME
  end
end
