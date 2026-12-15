require "test_helper"

class OCamlRepresentationBracketsTest < RosettaTest
  track "ocaml"

  def test_ignores_begin_and_end
    assert_same_representation <<~SOLUTION, <<~SAME
      let double count = begin count * 2 end
    SOLUTION
      let double count = (count * 2)
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      let double count = twice (count)
    SOLUTION
      let double count = twice count
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let total left right count = (left + right) * count
    SOLUTION
      let total left right count = ((left + right)) * count
    SAME
  end

  def test_ignores_space_in_bracketed_operators
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = List.fold_left ( + ) 0
    SOLUTION
      let total = List.fold_left (+) 0
    SAME
  end

  def test_keeps_brackets_around_arguments_that_group
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let double count = twice (increment count)
    SOLUTION
      let double count = twice increment count
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let minus left middle right = left - (middle - right)
    SOLUTION
      let minus left middle right = left - middle - right
    DIFFERENT
  end
end
