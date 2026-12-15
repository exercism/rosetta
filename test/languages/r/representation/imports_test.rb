require "test_helper"

class RRepresentationImportsTest < RosettaTest
  track "r"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      add <- function(left, right) left + right # The sum
    SOLUTION
      add <- function(left, right) left + right
    SAME
  end

  def test_drops_installing_a_missing_package
    assert_same_representation <<~SOLUTION, <<~SAME
      if (!require(dplyr)) install.packages("dplyr")
      count <- 1
    SOLUTION
      count <- 1
    SAME
  end

  def test_drops_library
    assert_same_representation <<~SOLUTION, <<~SAME
      library(stringr)
      count <- 1
    SOLUTION
      count <- 1
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require("dplyr")
      count <- 1
    SOLUTION
      count <- 1
    SAME
  end

  def test_keeps_calls_after_imports_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      library(stringr)
      shout <- toupper("a")
    SOLUTION
      library(stringr)
      shout <- tolower("a")
    DIFFERENT
  end

  def test_keeps_if_apart_from_installing
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if (!is.null(items)) install.packages("dplyr")
    SOLUTION
      install.packages("dplyr")
    DIFFERENT
  end
end
