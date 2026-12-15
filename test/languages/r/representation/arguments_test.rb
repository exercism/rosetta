require "test_helper"

class RRepresentationArgumentsTest < RosettaTest
  track "r"

  def test_ignores_spaces_around_left_out_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      column <- items[ , 1]
    SOLUTION
      column <- items[,1]
    SAME
  end

  def test_keeps_a_left_out_argument_apart_from_none
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      row <- items[1, ]
    SOLUTION
      row <- items[1]
    DIFFERENT
  end

  def test_keeps_arguments_with_a_name_and_no_value
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      points <- switch(card, ace = , king = 10)
    SOLUTION
      points <- switch(card, ace, king = 10)
    DIFFERENT
  end

  def test_keeps_the_place_of_arguments_left_out
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      column <- items[, 1]
    SOLUTION
      column <- items[1, ]
    DIFFERENT
  end

  def test_treats_argument_names_in_backticks_as_names
    assert_same_representation <<~SOLUTION, <<~SAME
      person <- list(`name` = "Ann")
    SOLUTION
      person <- list(name = "Ann")
    SAME
  end
end
