require "test_helper"

class PrologRepresentationDirectivesTest < RosettaTest
  track "prolog"

  def test_drops_ensure_loaded
    assert_same_representation <<~SOLUTION, <<~SAME
      :- ensure_loaded(library(lists)).
      total(Items, Sum) :- sum_list(Items, Sum).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).
    SAME
  end

  def test_drops_use_module_with_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      :- use_module(library(apply), [maplist/3]).
      double(Items, Doubled) :- maplist(twice, Items, Doubled).
    SOLUTION
      double(Items, Doubled) :- maplist(twice, Items, Doubled).
    SAME
  end

  def test_drops_use_module
    assert_same_representation <<~SOLUTION, <<~SAME
      :- use_module(library(lists)).
      total(Items, Sum) :- sum_list(Items, Sum).
    SOLUTION
      total(Items, Sum) :- sum_list(Items, Sum).
    SAME
  end

  def test_keeps_module_declarations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      :- module(maths, [add/3]).
      add(Left, Right, Sum) :- Sum is Left + Right.
    SOLUTION
      add(Left, Right, Sum) :- Sum is Left + Right.
    DIFFERENT
  end

  def test_keeps_other_directives
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      :- set_prolog_flag(double_quotes, chars).
      greeting("hi").
    SOLUTION
      greeting("hi").
    DIFFERENT
  end
end
