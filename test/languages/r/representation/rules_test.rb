require "test_helper"

class RRepresentationRulesTest < RosettaTest
  track "r"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      add <- function(
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- (price * count) + tax
    SOLUTION
      total <- price * count + tax
    SAME
  end

  def test_ignores_line_breaks_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- sum(1,
                   2)
    SOLUTION
      total <- sum(1, 2)
    SAME
  end

  def test_ignores_names
    solution = <<~SOLUTION
      add <- function(left, right) left + right
    SOLUTION
    assert_same_representation solution, <<~SAME
      plus <- function(first, second) first + second
    SAME
    refute_same_representation solution, <<~DIFFERENT
      add <- function(left, right) left + left
    DIFFERENT
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      count <- 1; total <- 2
    SOLUTION
      count <- 1
      total <- 2
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      count <- 1;
    SOLUTION
      count <- 1
    SAME
  end

  def test_keeps_braces
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      check <- function(flag) if (flag) { 1 }
    SOLUTION
      check <- function(flag) if (flag) 1
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total <- (price + tax) * count
    SOLUTION
      total <- price + tax * count
    DIFFERENT
  end

  def test_keeps_in_apart_from_modulo
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      found <- left %in% right
    SOLUTION
      found <- left %% right
    DIFFERENT
  end

  def test_keeps_namespaced_calls_apart_from_plain_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      found <- function(text) stringr::str_detect(text, "a")
    SOLUTION
      found <- function(text) str_detect(text, "a")
    DIFFERENT
  end

  def test_keeps_special_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rest <- left %% right
    SOLUTION
      rest <- left %/% right
    DIFFERENT
  end

  def test_treats_double_stars_as_carets
    assert_same_representation <<~SOLUTION, <<~SAME
      square <- count ** 2
    SOLUTION
      square <- count ^ 2
    SAME
  end

  def test_treats_lambdas_as_functions
    assert_same_representation <<~'SOLUTION', <<~SAME
      double <- \(number) number * 2
    SOLUTION
      double <- function(number) number * 2
    SAME
  end

  def test_treats_names_in_backticks_as_names
    assert_same_representation <<~SOLUTION, <<~SAME
      total <- `sum`(items)
    SOLUTION
      total <- sum(items)
    SAME
  end
end
