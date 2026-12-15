require "test_helper"

class ErlangRepresentationAttributesTest < RosettaTest
  track "erlang"

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      -import(lists, [sum/1]).
      total(Items) -> sum(Items).
    SOLUTION
      total(Items) -> sum(Items).
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      -include("maths.hrl").
      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SAME
  end

  def test_drops_library_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      -include_lib("eunit/include/eunit.hrl").
      add(Left, Right) -> Left + Right.
    SOLUTION
      add(Left, Right) -> Left + Right.
    SAME
  end

  def test_ignores_behavior_spelling
    assert_same_representation <<~SOLUTION, <<~SAME
      -behavior(gen_server).
    SOLUTION
      -behaviour(gen_server).
    SAME
  end

  def test_keeps_behaviours_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      -behaviour(gen_server).
    SOLUTION
      -behaviour(gen_statem).
    DIFFERENT
  end

  def test_keeps_export_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      -export_type([amount/0]).
      -type amount() :: integer().
    SOLUTION
      -type amount() :: integer().
    DIFFERENT
  end

  def test_keeps_exports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      -export([add/1]).
      add(Count) -> Count + 1.
    SOLUTION
      add(Count) -> Count + 1.
    DIFFERENT
  end
end
