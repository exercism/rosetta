require "test_helper"

class RRepresentationAssignmentsTest < RosettaTest
  track "r"

  def test_keeps_assignment_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count <- 1
    SOLUTION
      count = 1
    DIFFERENT
  end

  def test_keeps_global_assignments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count <- 1
    SOLUTION
      count <<- 1
    DIFFERENT
  end

  def test_treats_right_assignments_as_left_assignments
    assert_same_representation <<~SOLUTION, <<~SAME
      1 -> count
    SOLUTION
      count <- 1
    SAME
  end

  def test_treats_right_global_assignments_as_left_global_assignments
    assert_same_representation <<~SOLUTION, <<~SAME
      1 ->> count
    SOLUTION
      count <<- 1
    SAME
  end
end
