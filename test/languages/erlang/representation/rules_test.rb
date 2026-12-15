require "test_helper"

class ErlangRepresentationRulesTest < RosettaTest
  track "erlang"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      add(Left, Right) -> .
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      %% Adds two numbers
      add(Left, Right) -> Left + Right. % the sum
    SOLUTION
      add(Left, Right) -> Left + Right.
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      sum(Left, Right) -> (Left + Right).
    SOLUTION
      sum(Left, Right) -> Left + Right.
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      add(Left, Right) ->
          Sum = Left + Right,
          Sum.
    SOLUTION
      add( Left,Right )->Sum=Left+Right,Sum.
    SAME
  end

  def test_keeps_and_apart_from_or_in_guards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      positive(Count) when Count > 0, Count < 9 -> Count.
    SOLUTION
      positive(Count) when Count > 0; Count < 9 -> Count.
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      remaining(Count) -> Count - (1 - 2).
    SOLUTION
      remaining(Count) -> Count - 1 - 2.
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total(Count) -> (Count + 1) * 2.
    SOLUTION
      total(Count) -> Count + 1 * 2.
    DIFFERENT
  end

  def test_keeps_clauses_of_one_function_together
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      size(0) -> small;
      size(Count) -> large.
    SOLUTION
      size(0) -> small.
      size(Count) -> large.
    DIFFERENT
  end

  def test_keeps_div_apart_from_slash
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      half(Count) -> Count / 2.
    SOLUTION
      half(Count) -> Count div 2.
    DIFFERENT
  end

  def test_keeps_exact_equality_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      is_one(Count) -> Count =:= 1.
    SOLUTION
      is_one(Count) -> Count == 1.
    DIFFERENT
  end

  def test_keeps_map_updates_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      update(Map) -> Map#{count := 1}.
    SOLUTION
      update(Map) -> Map#{count => 1}.
    DIFFERENT
  end

  def test_keeps_negation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      flip(Count) -> -Count.
    SOLUTION
      flip(Count) -> Count.
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next(Count) -> Count + 1.
    SOLUTION
      next(Count) -> Count - 1.
    DIFFERENT
  end

  def test_keeps_repeated_variables_apart_from_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      same(Item, Item) -> true.
    SOLUTION
      same(_, _) -> true.
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      remaining(Left, Right) -> Left - Right.
    SOLUTION
      remaining(Left, Right) -> Right - Left.
    DIFFERENT
  end

  def test_keeps_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ignore(_) -> ok.
    SOLUTION
      ignore(Item) -> ok.
    DIFFERENT
  end
end
