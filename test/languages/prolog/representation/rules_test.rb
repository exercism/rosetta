require "test_helper"

class PrologRepresentationRulesTest < RosettaTest
  track "prolog"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      add(Left, Right) :- .
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Adds two numbers */
      add(Left, Right, Sum) :- Sum is Left + Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      %% Adds two numbers
      add(Left, Right, Sum) :- Sum is Left + Right. % the sum
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SAME
  end

  def test_drops_empty_list_tails
    assert_same_representation <<~SOLUTION, <<~SAME
      items([a|[]]).
    SOLUTION
      items([a]).
    SAME
  end

  def test_ignores_brackets_around_negation
    assert_same_representation <<~SOLUTION, <<~SAME
      limit(- 1).
    SOLUTION
      limit(-(1)).
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      check(Count) :- (Count > 1 -> true ; false).
    SOLUTION
      check(Count) :- Count > 1 -> true ; false.
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      add(Left, Right, Sum) :-
          Total is Left + Right,
          Sum = Total.
    SOLUTION
      add( Left,Right,Sum ):-Total is Left+Right,Sum=Total.
    SAME
  end

  def test_ignores_spaces_in_empty_braces
    assert_same_representation <<~SOLUTION, <<~SAME
      block({ }).
    SOLUTION
      block({}).
    SAME
  end

  def test_ignores_spaces_in_empty_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      items([ ]).
    SOLUTION
      items([]).
    SAME
  end

  def test_joins_nested_list_tails
    assert_same_representation <<~SOLUTION, <<~SAME
      items([a|[b, c]]).
    SOLUTION
      items([a, b, c]).
    SAME
  end

  def test_keeps_a_conjunction_in_brackets_as_one_argument
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check :- call((first, second)).
    SOLUTION
      check :- call(first, second).
    DIFFERENT
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check(Item) :- first(Item), second(Item).
    SOLUTION
      check(Item) :- first(Item) ; second(Item).
    DIFFERENT
  end

  def test_keeps_arithmetic_equality_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      is_one(Count) :- Count =:= 1.
    SOLUTION
      is_one(Count) :- Count == 1.
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      remaining(Count, Rest) :- Rest is Count - (1 - 2).
    SOLUTION
      remaining(Count, Rest) :- Rest is Count - 1 - 2.
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total(Count, Sum) :- Sum is (Count + 1) * 2.
    SOLUTION
      total(Count, Sum) :- Sum is Count + 1 * 2.
    DIFFERENT
  end

  def test_keeps_negation
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      missing(Item) :- \+ present(Item).
    SOLUTION
      missing(Item) :- present(Item).
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next(Count, Next) :- Next is Count + 1.
    SOLUTION
      next(Count, Next) :- Next is Count - 1.
    DIFFERENT
  end

  def test_keeps_postfix_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      later(Date, Next) :- date_add(Date, 7 days, Next).
    SOLUTION
      later(Date, Next) :- date_add(Date, 7 months, Next).
    DIFFERENT
  end

  def test_keeps_repeated_variables_apart_from_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      same(Item, Item).
    SOLUTION
      same(_, _).
    DIFFERENT
  end

  def test_keeps_the_cut
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first(Item) :- member(Item, [a]), !.
    SOLUTION
      first(Item) :- member(Item, [a]).
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      remaining(Left, Right, Rest) :- Rest is Left - Right.
    SOLUTION
      remaining(Left, Right, Rest) :- Rest is Right - Left.
    DIFFERENT
  end

  def test_keeps_unification_apart_from_evaluation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      one(Count) :- Count = 1.
    SOLUTION
      one(Count) :- Count is 1.
    DIFFERENT
  end

  def test_keeps_variable_tails_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items([a|Rest]).
    SOLUTION
      items([a, Rest]).
    DIFFERENT
  end

  def test_keeps_wildcards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ignore(_).
    SOLUTION
      ignore(Item).
    DIFFERENT
  end
end
