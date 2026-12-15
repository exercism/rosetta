require "test_helper"

class JuliaRepresentationRulesTest < RosettaTest
  track "julia"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      function add(
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (price * count) + tax
    SOLUTION
      total = price * count + tax
    SAME
  end

  def test_ignores_names
    solution = <<~SOLUTION
      add(left, right) = left + right
    SOLUTION
    assert_same_representation solution, <<~SAME
      plus(first, second) = first + second
    SAME
    refute_same_representation solution, <<~DIFFERENT
      add(left, right) = left + left
    DIFFERENT
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1; total = 2
    SOLUTION
      count = 1
      total = 2
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      items = [1, 2,]
    SOLUTION
      items = [1, 2]
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total = add(1, 2,)
    SOLUTION
      total = add(1, 2)
    SAME
  end

  def test_ignores_trailing_commas_in_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      pair = (1, 2,)
    SOLUTION
      pair = (1, 2)
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1;
    SOLUTION
      count = 1
    SAME
  end

  def test_keeps_baremodules_apart_from_modules
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      baremodule Maths end
    SOLUTION
      module Maths end
    DIFFERENT
  end

  def test_keeps_do_tuples_apart_from_do_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      map(pairs) do (left, right)
          left
      end
    SOLUTION
      map(pairs) do left, right
          left
      end
    DIFFERENT
  end

  def test_keeps_keyword_arguments_apart_from_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sorted = sort(items, by = length)
    SOLUTION
      sorted = sort(items, (by = length))
    DIFFERENT
  end

  def test_keeps_mutable_structs_apart_from_structs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      mutable struct Point end
    SOLUTION
      struct Point end
    DIFFERENT
  end

  def test_keeps_named_tuples_apart_from_tuples
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pair = (; left = 1)
    SOLUTION
      pair = (left = 1,)
    DIFFERENT
  end

  def test_keeps_semicolons_before_keyword_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = add(1; extra = 2)
    SOLUTION
      total = add(1, extra = 2)
    DIFFERENT
  end
end
