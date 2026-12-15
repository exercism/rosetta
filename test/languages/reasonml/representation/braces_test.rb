require "test_helper"

class ReasonmlRepresentationBracesTest < RosettaTest
  track "reasonml"

  def test_ignores_braces_around_a_case_body
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe = count => switch (count) { | 0 => { "none" } | _ => "some" };
    SOLUTION
      let describe = count => switch (count) { | 0 => "none" | _ => "some" };
    SAME
  end

  def test_ignores_braces_around_a_curried_function
    assert_same_representation <<~SOLUTION, <<~SAME
      let add = (left) => { (right, extra) => left + right + extra };
    SOLUTION
      let add = (left, right, extra) => left + right + extra;
    SAME
  end

  def test_ignores_braces_around_one_expression
    assert_same_representation <<~SOLUTION, <<~SAME
      let next = count => { count + 1 };
    SOLUTION
      let next = count => count + 1;
    SAME
  end

  def test_ignores_braces_around_several_statements_in_a_case
    assert_same_representation <<~SOLUTION, <<~SAME
      let describe = count => switch (count) { | 0 => { log(count); "none" } | _ => "some" };
    SOLUTION
      let describe = count => switch (count) { | 0 => log(count); "none" | _ => "some" };
    SAME
  end

  def test_keeps_braces_that_hold_a_statement
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let next = count => { let step = count; step };
    SOLUTION
      let next = count => count;
    DIFFERENT
  end
end
