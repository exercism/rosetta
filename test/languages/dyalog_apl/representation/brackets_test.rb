require "test_helper"

class DyalogAplRepresentationBracketsTest < RosettaTest
  track "dyalog-apl"

  def test_ignores_brackets_around_a_dfn
    assert_same_representation <<~SOLUTION, <<~SAME
      total←({⍵+1}) items
    SOLUTION
      total←{⍵+1} items
    SAME
  end

  def test_ignores_brackets_around_a_string
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting←('One for '),name
    SOLUTION
      greeting←'One for ',name
    SAME
  end

  def test_ignores_brackets_around_a_whole_result
    assert_same_representation <<~SOLUTION, <<~SAME
      Increase←{(⍵+1)}
    SOLUTION
      Increase←{⍵+1}
    SAME
  end

  def test_ignores_brackets_around_an_index
    assert_same_representation <<~SOLUTION, <<~SAME
      total←items[(1 2)]
    SOLUTION
      total←items[1 2]
    SAME
  end

  def test_ignores_brackets_around_guards
    assert_same_representation <<~SOLUTION, <<~SAME
      Pick←{(⍵=0):(1 2)}
    SOLUTION
      Pick←{⍵=0:1 2}
    SAME
  end

  def test_ignores_brackets_around_one_item
    assert_same_representation <<~SOLUTION, <<~SAME
      Total←{items (2) ⍵}
    SOLUTION
      Total←{items 2 ⍵}
    SAME
  end

  def test_ignores_brackets_around_whole_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      items←(1 2 3)
    SOLUTION
      items←1 2 3
    SAME
  end

  def test_ignores_nested_brackets_around_one_item
    assert_same_representation <<~SOLUTION, <<~SAME
      total←((count))+1
    SOLUTION
      total←count+1
    SAME
  end

  def test_keeps_array_notation_apart_from_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items←(1 2 ⋄)
    SOLUTION
      items←1 2
    DIFFERENT
  end

  def test_keeps_array_notation_apart_from_square_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items←(1 2 ⋄ 3 4)
    SOLUTION
      items←[1 2 ⋄ 3 4]
    DIFFERENT
  end

  def test_keeps_brackets_around_a_train
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Mean←(+⌿÷≢)
      total←(+⌿÷≢) items
    SOLUTION
      Mean←(+⌿÷≢)
      total←+⌿÷≢ items
    DIFFERENT
  end

  def test_keeps_brackets_around_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Set←{(count←⍵)}
    SOLUTION
      Set←{count←⍵}
    DIFFERENT
  end

  def test_keeps_brackets_around_several_items
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Total←{items (left right) ⍵}
    SOLUTION
      Total←{items left right ⍵}
    DIFFERENT
  end

  def test_keeps_brackets_around_strands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items←(1 2)(3 4)
    SOLUTION
      items←1 2 3 4
    DIFFERENT
  end

  def test_keeps_brackets_around_the_argument_of_a_header
    refute_same_representation <<-'SOLUTION', <<-'DIFFERENT'
 result←Total(first second)
 result←first
    SOLUTION
 result←Total first
 result←first
    DIFFERENT
  end

  def test_keeps_brackets_on_the_left_of_an_assignment_that_select_part
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (2↑items)←0
    SOLUTION
      2↑items←0
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Double←{(1+⍵)×2}
    SOLUTION
      Double←{1+⍵×2}
    DIFFERENT
  end
end
