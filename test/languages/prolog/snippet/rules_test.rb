require "test_helper"

class PrologSnippetRulesTest < RosettaTest
  track "prolog"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right, Sum) :- Sum is Left + Right.



      sub(Left, Right, Diff) :- Diff is Left - Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.

      sub(Left, Right, Diff) :- Diff is Left - Right.
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      percent(0'%).
    SOLUTION
      percent(0'%).
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      rate("100% sure").
    SOLUTION
      rate("100% sure").
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      total(Items, Sum) :- sum_list(Items, Sum).

      :- use_module(library(lists)).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).

      :- use_module(library(lists)).
    SNIPPET
  end

  def test_keeps_module_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right, Sum) :- Sum is Left + Right.

      :- module(maths, [add/3]).
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.

      :- module(maths, [add/3]).
    SNIPPET
  end

  def test_keeps_other_directives_at_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- dynamic count/1.

      count(0).
    SOLUTION
      :- dynamic count/1.

      count(0).
    SNIPPET
  end

  def test_keeps_percent_signs_in_quoted_atoms
    assert_snippet <<~SOLUTION, <<~SNIPPET
      rate('100% sure').
    SOLUTION
      rate('100% sure').
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      add(Left, Right, Sum) :- Sum is Left + Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right, Sum) :- Sum is Left + Right. % the sum
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      %% Adds two numbers
      add(Left, Right, Sum) :- Sum is Left + Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SNIPPET
  end

  def test_skips_ensure_loaded
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- ensure_loaded(library(lists)).

      total(Items, Sum) :- sum_list(Items, Sum).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).
    SNIPPET
  end

  def test_skips_module_header_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- module(maths, [total/2]).
      :- use_module(library(lists)).

      total(Items, Sum) :- sum_list(Items, Sum).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- module(maths, [add/3]).

      add(Left, Right, Sum) :- Sum is Left + Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SNIPPET
  end

  def test_skips_use_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- use_module(library(lists)).

      total(Items, Sum) :- sum_list(Items, Sum).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      add(Left, Right, Sum) :- Sum is Left + Right.


    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    SNIPPET
  end

  def test_skips_the_module_header_and_imports_and_removes_comments_around_clauses
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- module(bank, [distance/3]).
      :- use_module(library(lists)).

      %% How far two balances are apart
      distance(Left, Right, Gap) :- % absolute
          Gap is abs(Left - Right).



      /* The opening balance */
      opening(100).
    SOLUTION
      distance(Left, Right, Gap) :-
          Gap is abs(Left - Right).

      opening(100).
    SNIPPET
  end

  def test_skips_imports_and_keeps_other_directives_and_comment_markers
    assert_snippet <<~SOLUTION, <<~SNIPPET
      % Greets people
      :- ensure_loaded(library(apply)).
      :- set_prolog_flag(double_quotes, codes).

      note("see % not a comment").

      %% Says hello
      greet(Name, Greeting) :-
          % say hello
          atom_concat('Hello, ', Name, Greeting). % done

      percent(0'%).
    SOLUTION
      :- set_prolog_flag(double_quotes, codes).

      note("see % not a comment").

      greet(Name, Greeting) :-
          atom_concat('Hello, ', Name, Greeting).

      percent(0'%).
    SNIPPET
  end

  def test_skips_imports_with_lists_and_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      :- use_module(library(lists)).
      :- use_module(library(apply), [maplist/3]).

      /* Doubles a number */
      double(Count, Twice) :-
          % multiply
          Twice is Count * 2. % twice

      %% Doubles every number
      doubled(Numbers, Doubled) :- maplist(double, Numbers, Doubled).
    SOLUTION
      double(Count, Twice) :-
          Twice is Count * 2.

      doubled(Numbers, Doubled) :- maplist(double, Numbers, Doubled).
    SNIPPET
  end
end
