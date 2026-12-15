require "test_helper"

class BashSnippetRulesTest < RosettaTest
  track "bash"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      echo "Item #1"
      echo 'Item #2'
    SOLUTION
      echo "Item #1"
      echo 'Item #2'
    SNIPPET
  end

  def test_keeps_indented_code_below_comments
    assert_snippet <<~SOLUTION, <<-'SNIPPET'
      #!/usr/bin/env bash

        greet() {
          echo "Hello, $1"
        }
        greet "$1"
    SOLUTION
  greet() {
    echo "Hello, $1"
  }
  greet "$1"
    SNIPPET
  end

  def test_keeps_length_operator
    assert_snippet <<~SOLUTION, <<~SNIPPET
      echo "${#1}"
    SOLUTION
      echo "${#1}"
    SNIPPET
  end

  def test_keeps_source_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greet() {
        echo "Hello, $1"
      }
      source ./utils.bash
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
      source ./utils.bash
    SNIPPET
  end

  def test_keeps_source_inside_a_function
    assert_snippet <<~SOLUTION, <<~SNIPPET
      greet() {
        source ./utils.bash
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        source ./utils.bash
        echo "Hello, $1"
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      name=$1 # The first argument
      echo "Hello, $name"
    SOLUTION
      name=$1
      echo "Hello, $name"
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Says hello
      greet() {
        # The greeting
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env bash
      echo "Hello, $1"
    SOLUTION
      echo "Hello, $1"
    SNIPPET
  end

  def test_skips_several_sources
    assert_snippet <<~SOLUTION, <<~SNIPPET
      source ./utils.bash
      source ./colors.bash

      greet() {
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SNIPPET
  end

  def test_skips_source_below_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env bash

      # Helpers
      source ./utils.bash

      greet() {
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SNIPPET
  end

  def test_skips_sources
    assert_snippet <<~SOLUTION, <<~SNIPPET
      source ./utils.bash

      greet() {
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SNIPPET
  end

  def test_removes_comments_and_skips_sources_in_a_greeting
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env bash

      # Helpers
      source ./utils.bash
      source ./colors.bash

      # Greets someone by name.
      greet() {
        local name=${1:-World} # The default name
        echo "Hello, $name"
      }

      greet "$1"
    SOLUTION
      greet() {
        local name=${1:-World}
        echo "Hello, $name"
      }

      greet "$1"
    SNIPPET
  end

  def test_keeps_comment_markers_and_a_late_source_in_a_reversal
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env bash
      # Reverses the first argument.

      main() {
        local reversed="" # Built up in the loop
        for ((i = ${#1} - 1; i >= 0; i--)); do
          reversed+="${1:i:1}"
        done
        echo "Item #1: $reversed"
      }

      main "$@"
      source ./report.bash
    SOLUTION
      main() {
        local reversed=""
        for ((i = ${#1} - 1; i >= 0; i--)); do
          reversed+="${1:i:1}"
        done
        echo "Item #1: $reversed"
      }

      main "$@"
      source ./report.bash
    SNIPPET
  end

  def test_keeps_indented_code_below_comments_in_a_leap_check
    assert_snippet <<~SOLUTION, <<-'SNIPPET'
      #!/usr/bin/env bash

        # Decides whether a year is a leap year.
        is_leap() {
          local year=$1
          if (( year % 400 == 0 )); then # Every 400 years
            echo true
          elif (( year % 100 == 0 )); then
            echo false
          else
            echo "$(( year % 4 == 0 ))"
          fi
        }
        is_leap "$1"
    SOLUTION
  is_leap() {
    local year=$1
    if (( year % 400 == 0 )); then
      echo true
    elif (( year % 100 == 0 )); then
      echo false
    else
      echo "$(( year % 4 == 0 ))"
    fi
  }
  is_leap "$1"
    SNIPPET
  end
end
