require "test_helper"

class ErlangSnippetRulesTest < RosettaTest
  track "erlang"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right) -> Left + Right.



      sub(Left, Right) -> Left - Right.
    SOLUTION
      add(Left, Right) -> Left + Right.

      sub(Left, Right) -> Left - Right.
    SNIPPET
  end

  def test_keeps_attributes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right) -> Left + Right.

      -export([add/2]).
    SOLUTION
      add(Left, Right) -> Left + Right.

      -export([add/2]).
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      percent() -> $%.
    SOLUTION
      percent() -> $%.
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      rate() -> "100% sure".
    SOLUTION
      rate() -> "100% sure".
    SNIPPET
  end

  def test_keeps_other_attributes_at_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -module(maths).
      -define(LIMIT, 10).

      within(Count) -> Count < ?LIMIT.
    SOLUTION
      -define(LIMIT, 10).

      within(Count) -> Count < ?LIMIT.
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add(Left, Right) -> Left + Right. % the sum
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      %% Adds two numbers
      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_attributes_in_any_order
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -export([add/2]).
      -module(maths).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_author
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -author("Ada").

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_behavior
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -behavior(gen_server).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_behaviour
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -behaviour(gen_server).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_compile
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -compile(export_all).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_export_type
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -export_type([amount/0]).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_exports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -export([add/2]).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -import(lists, [sum/1]).

      total(Items) -> sum(Items).
    SOLUTION
      total(Items) -> sum(Items).
    SNIPPET
  end

  def test_skips_include_libs
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -include_lib("eunit/include/eunit.hrl").

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -include("maths.hrl").

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -module(maths).

      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      add(Left, Right) -> Left + Right.


    SOLUTION
      add(Left, Right) -> Left + Right.
    SNIPPET
  end

  def test_skips_the_header_and_removes_comments_around_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -module(bank).
      -export([distance/2]).
      -include_lib("eunit/include/eunit.hrl").

      %% How far two balances are apart
      distance(Left, Right) -> % absolute
          abs(Left - Right).



      %% The opening balance
      opening() -> 100.
    SOLUTION
      distance(Left, Right) ->
          abs(Left - Right).

      opening() -> 100.
    SNIPPET
  end

  def test_skips_behaviour_and_exports_and_keeps_a_define_with_a_comment_marker
    assert_snippet <<~SOLUTION, <<~SNIPPET
      % Greets people
      -module(greeting).
      -behaviour(gen_server).
      -export([greet/1, shout/1]).

      -define(NOTE, "see % not a comment").

      %% Says hello
      greet(Name) ->
          % say hello
          "Hello, " ++ Name ++ "!". % done

      shout(Name) -> string:uppercase(greet(Name)).
    SOLUTION
      -define(NOTE, "see % not a comment").

      greet(Name) ->
          "Hello, " ++ Name ++ "!".

      shout(Name) -> string:uppercase(greet(Name)).
    SNIPPET
  end

  def test_skips_attributes_and_keeps_a_character_that_looks_like_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      -module(calendar_days).
      -author("Ada").
      -compile(export_all).
      -import(lists, [map/2]).

      %% Doubles every number
      doubled(Numbers) ->
          % multiply each one
          map(fun(Number) -> Number * 2 end, Numbers).

      letter() -> $%. % a percent sign
    SOLUTION
      doubled(Numbers) ->
          map(fun(Number) -> Number * 2 end, Numbers).

      letter() -> $%.
    SNIPPET
  end
end
