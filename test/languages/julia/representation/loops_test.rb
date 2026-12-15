require "test_helper"

class JuliaRepresentationLoopsTest < RosettaTest
  track "julia"

  def test_ignores_the_element_of_sign_in_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      for index ∈ 1:3 end
    SOLUTION
      for index in 1:3 end
    SAME
  end

  def test_ignores_the_equals_sign_in_comprehensions
    assert_same_representation <<~SOLUTION, <<~SAME
      doubled = [item * 2 for item = items]
    SOLUTION
      doubled = [item * 2 for item in items]
    SAME
  end

  def test_ignores_the_equals_sign_in_loops
    assert_same_representation <<~SOLUTION, <<~SAME
      for index = 1:3 end
    SOLUTION
      for index in 1:3 end
    SAME
  end

  def test_keeps_outer_in_loops
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for outer index in 1:3 end
    SOLUTION
      for index in 1:3 end
    DIFFERENT
  end
end
