require "test_helper"

class MoonscriptRepresentationLayoutTest < RosettaTest
  track "moonscript"

  def test_ignores_bodies_on_the_same_line_in_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      double = (count) -> count * 2
    SOLUTION
      double = (count) ->
        count * 2
    SAME
  end

  def test_ignores_do_in_for_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      for index = 1, 3 do print index
    SOLUTION
      for index = 1, 3
        print index
    SAME
  end

  def test_ignores_do_in_while_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      while ready do run!
    SOLUTION
      while ready
        run!
    SAME
  end

  def test_ignores_empty_parameter_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      run = () -> 1
    SOLUTION
      run = -> 1
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      total = add 1,
        2
    SOLUTION
      total = add 1, 2
    SAME
  end

  def test_ignores_then_in_switch
    assert_same_representation <<~SOLUTION, <<~SAME
      switch count
        when 1 then run!
    SOLUTION
      switch count
        when 1
          run!
    SAME
  end

  def test_ignores_then_with_else
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready then run! else wait!
    SOLUTION
      if ready
        run!
      else
        wait!
    SAME
  end

  def test_ignores_then
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready then run!
    SOLUTION
      if ready
        run!
    SAME
  end
end
