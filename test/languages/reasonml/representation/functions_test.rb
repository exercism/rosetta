require "test_helper"

class ReasonmlRepresentationFunctionsTest < RosettaTest
  track "reasonml"

  def test_ignores_curried_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      let add = left => right => left + right;
    SOLUTION
      let add = (left, right) => left + right;
    SAME
  end

  def test_ignores_the_form_of_the_fast_pipe
    assert_same_representation <<~SOLUTION, <<~SAME
      let show = count => count->print;
    SOLUTION
      let show = count => count |. print;
    SAME
  end

  def test_keeps_a_function_apart_from_the_function_it_returns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let make = () => () => 1;
    SOLUTION
      let make = () => 1;
    DIFFERENT
  end

  def test_keeps_a_returned_function_apart_when_the_return_type_is_given
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let adder = (left): (int => int) => right => left + right;
    SOLUTION
      let adder = (left, right) => left + right;
    DIFFERENT
  end

  def test_keeps_the_fast_pipe_apart_from_the_pipe
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show = count => count->print;
    SOLUTION
      let show = count => count |> print;
    DIFFERENT
  end
end
