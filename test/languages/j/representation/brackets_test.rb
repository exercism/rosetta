require "test_helper"

class JRepresentationBracketsTest < RosettaTest
  track "j"

  def test_ignores_brackets_around_a_whole_sentence
    assert_same_representation <<~SOLUTION, <<~SAME
      mean =: (+/ % #)
    SOLUTION
      mean =: +/ % #
    SAME
  end

  def test_ignores_brackets_around_an_if_condition
    assert_same_representation <<~SOLUTION, <<~SAME
      check =: {{ if. (y = 1) do. y end. }}
    SOLUTION
      check =: {{ if. y = 1 do. y end. }}
    SAME
  end

  def test_ignores_brackets_around_one_item
    assert_same_representation <<~SOLUTION, <<~SAME
      total =: add (2) y
    SOLUTION
      total =: add 2 y
    SAME
  end

  def test_keeps_brackets_around_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: (count =. 1) + count
    SOLUTION
      total =: count =. 1 + count
    DIFFERENT
  end

  def test_keeps_brackets_around_several_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: add (left right) y
    SOLUTION
      total =: add left right y
    DIFFERENT
  end

  def test_keeps_brackets_on_the_left_of_an_assignment
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (names) =: 1
    SOLUTION
      names =: 1
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: (add + 1) * 2
    SOLUTION
      total =: add + 1 * 2
    DIFFERENT
  end

  def test_keeps_brackets_that_make_a_train
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: (+/ % #) y
    SOLUTION
      total =: +/ % # y
    DIFFERENT
  end
end
