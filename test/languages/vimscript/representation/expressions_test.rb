require "test_helper"

class VimscriptRepresentationExpressionsTest < RosettaTest
  track "vimscript"

  def test_ignores_brackets_around_a_vim9_lambda_body
    assert_same_representation <<~SOLUTION, <<~SAME
      vim9script
      var double = (value) => (value * 2)
    SOLUTION
      vim9script
      var double = (value) => value * 2
    SAME
  end

  def test_ignores_brackets_around_minus_before_a_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = left - right . suffix
    SOLUTION
      let result = (left - right) .. suffix
    SAME
  end

  def test_ignores_brackets_around_times_before_a_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = left * right . suffix
    SOLUTION
      let result = (left * right) .. suffix
    SAME
  end

  def test_ignores_brackets_on_the_right_of_a_conditional
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = first ? second : third ? fourth : fifth
    SOLUTION
      let result = first ? second : (third ? fourth : fifth)
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = (left && right) || other
    SOLUTION
      let result = left && right || other
    SAME
  end

  def test_ignores_grouping_brackets_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = Add((left), (right + 1))
    SOLUTION
      let result = Add(left, right + 1)
    SAME
  end

  def test_ignores_one_dot_before_a_call
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = prefix . Name(1)
    SOLUTION
      let greeting = prefix .. Name(1)
    SAME
  end

  def test_ignores_one_dot_or_two
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = prefix . name
    SOLUTION
      let greeting = prefix .. name
    SAME
  end

  def test_keeps_brackets_around_a_concatenation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left - right . suffix
    SOLUTION
      let result = left - (right . suffix)
    DIFFERENT
  end

  def test_keeps_brackets_around_a_conditional_on_the_left
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = first ? second : third ? fourth : fifth
    SOLUTION
      let result = (first ? second : third) ? fourth : fifth
    DIFFERENT
  end

  def test_keeps_brackets_around_addition_before_times
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = (left + right) * 2
    SOLUTION
      let result = left + right * 2
    DIFFERENT
  end

  def test_keeps_brackets_in_a_vim9_lambda_body
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      vim9script
      var Double = (value) => (value + 1) * 2
    SOLUTION
      vim9script
      var Double = (value) => value + 1 * 2
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left - (middle - right)
    SOLUTION
      let result = left - middle - right
    DIFFERENT
  end

  def test_keeps_case_ignoring_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left ==# right
    SOLUTION
      let result = left ==? right
    DIFFERENT
  end

  def test_keeps_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left == right
    SOLUTION
      let result = left ==# right
    DIFFERENT
  end

  def test_keeps_is_apart_from_equals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left is right
    SOLUTION
      let result = left == right
    DIFFERENT
  end

  def test_keeps_member_access_apart_from_concatenation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left . right
    SOLUTION
      let result = left.right
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left + 1
    SOLUTION
      let result = left - 1
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let result = left - right
    SOLUTION
      let result = right - left
    DIFFERENT
  end

  def test_ignores_brackets_around_a_sign_before_a_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      let result = - left . suffix
    SOLUTION
      let result = (-left) .. suffix
    SAME
  end
end
