require "test_helper"

class RRepresentationNamesTest < RosettaTest
  track "r"

  def test_keeps_fields_that_are_only_read
    assert_names(
      <<~SOLUTION,
        get <- function(robot) robot$direction
      SOLUTION
      placeholders: %w[get robot],
      unchanged: %w[direction]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        shout <- function(text) toupper(text)
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_names_after_double_colons
    assert_names(
      <<~SOLUTION,
        found <- function(text) stringr::str_detect(text, "a")
      SOLUTION
      placeholders: %w[found text],
      unchanged: %w[stringr str_detect]
    )
  end

  def test_keeps_names_of_library_arguments
    assert_names(
      <<~SOLUTION,
        joined <- function(items) paste(items, collapse = "")
      SOLUTION
      placeholders: %w[joined items],
      unchanged: %w[paste collapse]
    )
  end

  def test_renames_fields_that_are_assigned
    assert_names(
      <<~SOLUTION,
        robot <- list()
        robot$direction <- "north"
      SOLUTION
      placeholders: %w[robot direction],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        add <- function(left, right) left + right
        total <- add(1, 2)
      SOLUTION
      placeholders: %w[add left right total],
      unchanged: %w[]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~'SOLUTION',
        double <- \(number) number * 2
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        total <- function(items) {
          sum <- 1
          sum + length(items)
        }
      SOLUTION
      placeholders: %w[total items sum],
      unchanged: %w[length]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for (item in items) print(item)
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[print]
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        greet <- function(name = "you") name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        greet <- function(name) name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_variables_assigned_with_equals
    assert_names(
      <<~SOLUTION,
        count = 1
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_assigned_with_global_arrows
    assert_names(
      <<~SOLUTION,
        total <- 0
        add <- function(count) total <<- total + count
      SOLUTION
      placeholders: %w[total add count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_assigned_with_right_arrows
    assert_names(
      <<~SOLUTION,
        1 -> count
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        count <- 1
        total <- count
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[]
    )
  end
end
