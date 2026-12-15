require "test_helper"

class MoonscriptRepresentationBracketsTest < RosettaTest
  track "moonscript"

  def test_ignores_brackets_on_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      print total, 1
    SOLUTION
      print(total, 1)
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (left + right)
    SOLUTION
      total = left + right
    SAME
  end

  def test_ignores_grouping_brackets_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (left + right) * (count)
    SOLUTION
      total = (left + right) * count
    SAME
  end

  def test_ignores_grouping_brackets_in_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      ready = left or (middle and right)
    SOLUTION
      ready = left or middle and right
    SAME
  end

  def test_keeps_brackets_around_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (run!)
    SOLUTION
      total = run!
    DIFFERENT
  end

  def test_keeps_brackets_around_varargs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first = (...) -> (...)
    SOLUTION
      first = (...) -> ...
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (left + right) * 2
    SOLUTION
      total = left + right * 2
    DIFFERENT
  end

  def test_keeps_grouped_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      print (left), right
    SOLUTION
      print(left), right
    DIFFERENT
  end

  def test_keeps_unbracketed_names_apart_from_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double = (count) -> count
    SOLUTION
      double = count -> count
    DIFFERENT
  end
end
