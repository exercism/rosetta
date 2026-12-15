require "test_helper"

class CoffeescriptRepresentationRulesTest < RosettaTest
  track "coffeescript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      total = (1 +
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds
      ###
      Block
      ###
      total = 1 # trailing
    SOLUTION
      total = 1
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      Leap = require './leap'
      {add} = require 'maths'
      total = 1
    SOLUTION
      total = 1
    SAME
  end

  def test_ignores_at_for_this_members
    assert_same_representation <<~SOLUTION, <<~SAME
      class Counter
        value: -> @count
    SOLUTION
      class Counter
        value: -> this.count
    SAME
  end

  def test_ignores_at_for_this
    assert_same_representation <<~SOLUTION, <<~SAME
      class Counter
        value: -> @
    SOLUTION
      class Counter
        value: -> this
    SAME
  end

  def test_ignores_bare_double_colon
    assert_same_representation <<~SOLUTION, <<~SAME
      total = Array::
    SOLUTION
      total = Array.prototype
    SAME
  end

  def test_ignores_braces_on_call_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      move row: 1, column: 2
    SOLUTION
      move {row: 1, column: 2}
    SAME
  end

  def test_ignores_braces_on_objects_over_several_lines
    assert_same_representation <<~SOLUTION, <<~SAME
      point =
        row: 1
        column: 2
    SOLUTION
      point = {row: 1, column: 2}
    SAME
  end

  def test_ignores_braces_on_objects
    assert_same_representation <<~SOLUTION, <<~SAME
      point = row: 1, column: 2
    SOLUTION
      point = {row: 1, column: 2}
    SAME
  end

  def test_ignores_brackets_on_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      print total, 1
    SOLUTION
      print(total, 1)
    SAME
  end

  def test_ignores_brackets_on_new
    assert_same_representation <<~SOLUTION, <<~SAME
      counter = new Counter 1
    SOLUTION
      counter = new Counter(1)
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (left + right)
    SOLUTION
      total = left + right
    SAME
  end

  def test_ignores_double_colon_for_prototype
    assert_same_representation <<~SOLUTION, <<~SAME
      total = Array::sum
    SOLUTION
      total = Array.prototype.sum
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      total = add 1,
        2
    SOLUTION
      total = add 1, 2
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      first = 1; second = 2
    SOLUTION
      first = 1
      second = 2
    SAME
  end

  def test_ignores_splat_dots_position_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (...items) -> items
    SOLUTION
      total = (items...) -> items
    SAME
  end

  def test_ignores_splat_dots_position
    assert_same_representation <<~SOLUTION, <<~SAME
      print ...items
    SOLUTION
      print items...
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      items = [1, 2,]
    SOLUTION
      items = [1, 2]
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (left + right) * 2
    SOLUTION
      total = left + right * 2
    DIFFERENT
  end

  def test_keeps_existence_checks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ready = counter?
    SOLUTION
      ready = counter
    DIFFERENT
  end

  def test_keeps_for_in_apart_from_for_of
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for item in items then print item
    SOLUTION
      for item of items then print item
    DIFFERENT
  end

  def test_keeps_objects_in_calls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      move row: 1, column: 2
    SOLUTION
      move {row: 1}, {column: 2}
    DIFFERENT
  end

  def test_keeps_requires_that_are_not_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      require './setup'
      total = 1
    SOLUTION
      total = 1
    DIFFERENT
  end

  def test_keeps_soaked_prototype_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = Array?::sum
    SOLUTION
      total = Array::sum
    DIFFERENT
  end

  def test_keeps_soaks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = counter?.count
    SOLUTION
      total = counter.count
    DIFFERENT
  end

  def test_keeps_thin_and_fat_arrows_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      show = -> 1
    SOLUTION
      show = => 1
    DIFFERENT
  end
end
