require "test_helper"

class PyretRepresentationRulesTest < RosettaTest
  track "pyret"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      fun double(number:
    SOLUTION
  end

  def test_ignores_brace_lambdas
    assert_same_representation <<~SOLUTION, <<~SAME
      doubled = lam(number): number * 2 end
    SOLUTION
      doubled = {(number): number * 2}
    SAME
  end

  def test_ignores_brackets_around_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total = double(count)
    SOLUTION
      total = (double(count))
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = left + right + tax
    SOLUTION
      total = (left + right) + tax
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      fun add(left, right): left + right end
    SOLUTION
      fun add(left,right):
        left + right
      end
    SAME
  end

  def test_ignores_the_bar_before_the_first_variant
    assert_same_representation <<~SOLUTION, <<~SAME
      data Shape:
        | circle
        | square
      end
    SOLUTION
      data Shape:
        circle
        | square
      end
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      items = [list: 1, 2]
    SOLUTION
      items = [list: 1, 2,]
    SAME
  end

  def test_ignores_trailing_semicolons_in_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      pair = {1; 2}
    SOLUTION
      pair = {1; 2;}
    SAME
  end

  def test_keeps_block_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun run():
        1
      end
    SOLUTION
      fun run() block:
        1
      end
    DIFFERENT
  end

  def test_keeps_brackets_around_different_operators
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ok = (ready and waiting) or done
    SOLUTION
      ok = ready and (waiting or done)
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left + (middle + right)
    SOLUTION
      total = left + middle + right
    DIFFERENT
  end

  def test_keeps_check_apart_from_examples
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check:
        double(2) is 4
      end
    SOLUTION
      examples:
        double(2) is 4
      end
    DIFFERENT
  end

  def test_keeps_custom_equality_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check:
        double(2) is%(same) 4
      end
    SOLUTION
      check:
        double(2) is 4
      end
    DIFFERENT
  end

  def test_keeps_dots_apart_from_bangs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      size = box.content
    SOLUTION
      size = box!content
    DIFFERENT
  end

  def test_keeps_is_apart_from_is_not
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check:
        double(2) is 4
      end
    SOLUTION
      check:
        double(2) is-not 4
      end
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left + right
    SOLUTION
      total = left - right
    DIFFERENT
  end

  def test_keeps_reasons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check:
        double(2) is 4 because "doubles"
      end
    SOLUTION
      check:
        double(2) is 4
      end
    DIFFERENT
  end

  def test_keeps_ref_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      data Box:
        | box(content)
      end
    SOLUTION
      data Box:
        | box(ref content)
      end
    DIFFERENT
  end

  def test_keeps_shadow_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fun double(number):
        number * 2
      end
    SOLUTION
      fun double(shadow number):
        number * 2
      end
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left - right
    SOLUTION
      total = right - left
    DIFFERENT
  end

  def test_keeps_tuple_items_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {left; right; extra} = pair
    SOLUTION
      {left; right} as extra = pair
    DIFFERENT
  end

  def test_keeps_whole_tuples_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      {left; right} = pair
    SOLUTION
      {left; right} as pair = items
    DIFFERENT
  end
end
