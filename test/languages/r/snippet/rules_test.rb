require "test_helper"

class RSnippetRulesTest < RosettaTest
  track "r"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double <- function(number) number * 2



      triple <- function(number) number * 3
    SOLUTION
      double <- function(number) number * 2

      triple <- function(number) number * 3
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      tag <- function(name) paste0("#", name)
    SOLUTION
      tag <- function(name) paste0("#", name)
    SNIPPET
  end

  def test_keeps_library_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      double <- function(number) number * 2
      library(stringr)
    SOLUTION
      double <- function(number) number * 2
      library(stringr)
    SNIPPET
  end

  def test_removes_comments_after_an_opening_brace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add <- function(left, right) { # Add them
        left + right
      }
    SOLUTION
      add <- function(left, right) {
        left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      add <- function(left, right) left + right # The sum
    SOLUTION
      add <- function(left, right) left + right
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      add <- function(left, right) {
        # Add them
        left + right
      }
    SOLUTION
      add <- function(left, right) {
        left + right
      }
    SNIPPET
  end

  def test_skips_libraries
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library(stringr)

      shout <- function(text) str_to_upper(text)
    SOLUTION
      shout <- function(text) str_to_upper(text)
    SNIPPET
  end

  def test_skips_loads_on_one_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library(stringr); library(purrr)

      shout <- function(text) str_to_upper(text)
    SOLUTION
      shout <- function(text) str_to_upper(text)
    SNIPPET
  end

  def test_skips_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require(stringr)

      shout <- function(text) str_to_upper(text)
    SOLUTION
      shout <- function(text) str_to_upper(text)
    SNIPPET
  end

  def test_skips_several_loads
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library(stringr)
      require(purrr)

      shout <- function(text) str_to_upper(text)
    SOLUTION
      shout <- function(text) str_to_upper(text)
    SNIPPET
  end

  def test_cleans_a_function_with_libraries_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library(stringr)
      require(purrr)

      # Checks whether a year is a leap year.
      is_leap_year <- function(year) { # the rule
        year %% 4 == 0 && (year %% 100 != 0 || year %% 400 == 0)
      }



      century <- function(year) year %/% 100 # which century
    SOLUTION
      is_leap_year <- function(year) {
        year %% 4 == 0 && (year %% 100 != 0 || year %% 400 == 0)
      }

      century <- function(year) year %/% 100
    SNIPPET
  end

  def test_cleans_a_function_with_loads_on_one_line_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      library(dplyr); library(tidyr)

      # Builds the sentence.
      two_fer <- function(name = "you") {
        # Use the default name
        paste0("One for ", name, ", one for me.") # The classic line
      }

      two_fer("Ann")
    SOLUTION
      two_fer <- function(name = "you") {
        paste0("One for ", name, ", one for me.")
      }

      two_fer("Ann")
    SNIPPET
  end

  def test_cleans_a_function_with_a_library_below_the_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Counts vowels
      count_vowels <- function(text) {
        letters <- strsplit(tolower(text), "")[[1]] # one at a time

        # Keep the vowels
        sum(letters %in% c("a", "e", "i", "o", "u"))
      }

      library(stringr)
    SOLUTION
      count_vowels <- function(text) {
        letters <- strsplit(tolower(text), "")[[1]]

        sum(letters %in% c("a", "e", "i", "o", "u"))
      }

      library(stringr)
    SNIPPET
  end
end
