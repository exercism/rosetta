require "test_helper"

class CoffeescriptRepresentationPostfixTest < RosettaTest
  track "coffeescript"

  def test_ignores_postfix_conditions_in_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      show = (item) -> print item if item
    SOLUTION
      show = (item) -> (print item if item)
    SAME
  end

  def test_ignores_postfix_for
    assert_same_representation <<~SOLUTION, <<~SAME
      print item for item in items
    SOLUTION
      for item in items then print item
    SAME
  end

  def test_ignores_postfix_if
    assert_same_representation <<~SOLUTION, <<~SAME
      run() if ready
    SOLUTION
      if ready then run()
    SAME
  end

  def test_ignores_postfix_loops_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      run (item) -> print item for item in items
    SOLUTION
      run (item) -> (print item for item in items)
    SAME
  end

  def test_ignores_postfix_unless
    assert_same_representation <<~SOLUTION, <<~SAME
      run() unless ready
    SOLUTION
      unless ready then run()
    SAME
  end

  def test_ignores_postfix_until
    assert_same_representation <<~SOLUTION, <<~SAME
      run() until ready
    SOLUTION
      until ready then run()
    SAME
  end

  def test_ignores_postfix_while
    assert_same_representation <<~SOLUTION, <<~SAME
      run() while ready
    SOLUTION
      while ready then run()
    SAME
  end

  def test_ignores_then_in_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready
        run()
      else if late then wait()
    SOLUTION
      if ready
        run()
      else if late
        wait()
    SAME
  end

  def test_ignores_then_in_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      double = (count) -> count * 2
    SOLUTION
      double = (count) ->
        count * 2
    SAME
  end

  def test_ignores_then_in_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      for item in items then print item
    SOLUTION
      for item in items
        print item
    SAME
  end

  def test_ignores_then
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready then run()
    SOLUTION
      if ready
        run()
    SAME
  end

  def test_ignores_values_on_the_next_line
    assert_same_representation <<~SOLUTION, <<~SAME
      total =
        1 + 2
    SOLUTION
      total = 1 + 2
    SAME
  end

  def test_keeps_if_apart_from_unless
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if ready then run()
    SOLUTION
      unless ready then run()
    DIFFERENT
  end

  def test_keeps_postfix_conditions_on_the_statement_they_follow
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      show = ->
        run()
        print 1 if ready
    SOLUTION
      show = ->
        run() if ready
        print 1
    DIFFERENT
  end

  def test_keeps_until_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      while ready then run()
    SOLUTION
      until ready then run()
    DIFFERENT
  end
end
