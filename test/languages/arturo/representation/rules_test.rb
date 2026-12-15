require "test_helper"

class ArturoRepresentationRulesTest < RosettaTest
  track "arturo"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      numbers: [
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ; Doubles a number
      double: function [number][
          number * 2 ; the answer
      ]
    SOLUTION
      double: function [number][
          number * 2
      ]
    SAME
  end

  def test_drops_imports_without_a_bang
    assert_same_representation <<~SOLUTION, <<~SAME
      import 'unitt
      total: 1
    SOLUTION
      total: 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import {unitt}!
      total: 1
    SOLUTION
      total: 1
    SAME
  end

  def test_ignores_brackets_around_one_value
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready = 1 [print "one"]
    SOLUTION
      if (ready) = 1 [print "one"]
    SAME
  end

  def test_ignores_commas_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      add: function [left right][left + right]
    SOLUTION
      add: function [left, right][left + right]
    SAME
  end

  def test_ignores_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      numbers: [1 2 3]
    SOLUTION
      numbers: [1, 2, 3]
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      double: function [number][number * 2]
    SOLUTION
      double: function [number][
          number * 2
      ]
    SAME
  end

  def test_keeps_blocks_apart_from_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items: [count]
    SOLUTION
      items: count
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total: (price + tax) * count
    SOLUTION
      total: price + tax * count
    DIFFERENT
  end

  def test_keeps_destructuring_apart_from_blocks
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      [left right]: @[1 2]
    SOLUTION
      [left right] @[1 2]
    DIFFERENT
  end

  def test_keeps_dictionaries_apart_from_blocks
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      person: #[name: "Rex"]
    SOLUTION
      person: [name: "Rex"]
    DIFFERENT
  end

  def test_keeps_functions_apart_from_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double: function [number][number * 2]
    SOLUTION
      double: method [number][number * 2]
    DIFFERENT
  end

  def test_keeps_literal_words_apart_from_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      inc 'count
    SOLUTION
      inc count
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total: left + right
    SOLUTION
      total: left - right
    DIFFERENT
  end

  def test_keeps_paths_apart_from_words
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      time: clock\hour
    SOLUTION
      time: clock hour
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total: left - right
    SOLUTION
      total: right - left
    DIFFERENT
  end

  def test_keeps_this_paths_apart_from_paths
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      time: \clock\hour
    SOLUTION
      time: clock\hour
    DIFFERENT
  end
end
