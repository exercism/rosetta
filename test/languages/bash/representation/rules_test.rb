require "test_helper"

class BashRepresentationRulesTest < RosettaTest
  track "bash"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      echo $(
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/env bash
      # Says hello
      echo "Hello, $1" # The greeting
    SOLUTION
      echo "Hello, $1"
    SAME
  end

  def test_drops_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      . ./utils.bash
      echo "Hello, $1"
    SOLUTION
      echo "Hello, $1"
    SAME
  end

  def test_drops_source_below_other_code
    assert_same_representation <<~SOLUTION, <<~SAME
      echo "Hello, $1"
      source ./utils.bash
    SOLUTION
      echo "Hello, $1"
    SAME
  end

  def test_drops_source
    assert_same_representation <<~SOLUTION, <<~SAME
      source ./utils.bash
      echo "Hello, $1"
    SOLUTION
      echo "Hello, $1"
    SAME
  end

  def test_ignores_backquotes
    assert_same_representation <<~SOLUTION, <<~SAME
      today=`date`
    SOLUTION
      today=$(date)
    SAME
  end

  def test_ignores_brackets_before_a_case_pattern
    assert_same_representation <<~SOLUTION, <<~SAME
      case $1 in
        (a) echo "A" ;;
      esac
    SOLUTION
      case $1 in
        a) echo "A" ;;
      esac
    SAME
  end

  def test_ignores_brackets_that_only_group_in_arithmetic
    assert_same_representation <<~SOLUTION, <<~SAME
      (( total = (price * count) + tax ))
    SOLUTION
      (( total = price * count + tax ))
    SAME
  end

  def test_ignores_semicolons_after_an_arithmetic_loop_header
    assert_same_representation <<~SOLUTION, <<~SAME
      for ((i = 0; i < 3; i++)); do
        echo "$i"
      done
    SOLUTION
      for ((i = 0; i < 3; i++))
      do
        echo "$i"
      done
    SAME
  end

  def test_ignores_semicolons_before_do
    assert_same_representation <<~SOLUTION, <<~SAME
      for word in "$@"; do
        echo "$word"
      done
    SOLUTION
      for word in "$@"
      do
        echo "$word"
      done
    SAME
  end

  def test_ignores_semicolons_before_then
    assert_same_representation <<~SOLUTION, <<~SAME
      if [[ -z $1 ]]; then
        echo "Empty"
      fi
    SOLUTION
      if [[ -z $1 ]]
      then
        echo "Empty"
      fi
    SAME
  end

  def test_ignores_semicolons_between_commands
    assert_same_representation <<~SOLUTION, <<~SAME
      cd "$1"; ls
    SOLUTION
      cd "$1"
      ls
    SAME
  end

  def test_ignores_the_function_keyword_with_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      function greet() {
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SAME
  end

  def test_ignores_the_function_keyword
    assert_same_representation <<~SOLUTION, <<~SAME
      function greet {
        echo "Hello, $1"
      }
    SOLUTION
      greet() {
        echo "Hello, $1"
      }
    SAME
  end

  def test_ignores_the_last_double_semicolon_of_a_case
    assert_same_representation <<~SOLUTION, <<~SAME
      case $1 in
        a) echo "A" ;;
        *) echo "Other" ;;
      esac
    SOLUTION
      case $1 in
        a) echo "A" ;;
        *) echo "Other"
      esac
    SAME
  end

  def test_ignores_the_old_arithmetic_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      total=$[1 + 2]
    SOLUTION
      total=$((1 + 2))
    SAME
  end

  def test_keeps_a_background_command_apart_from_a_separator
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sleep 1; echo "Done"
    SOLUTION
      sleep 1 & echo "Done"
    DIFFERENT
  end

  def test_keeps_a_function_body_in_braces_apart_from_a_subshell
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greet() { echo "Hello, $1"; }
    SOLUTION
      greet() ( echo "Hello, $1" )
    DIFFERENT
  end

  def test_keeps_a_group_apart_from_a_subshell
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { cd "$1"; ls; }
    SOLUTION
      ( cd "$1"; ls )
    DIFFERENT
  end

  def test_keeps_a_group_apart_from_arithmetic
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { total; }
    SOLUTION
      (( total ))
    DIFFERENT
  end

  def test_keeps_a_pipe_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "$1" | rev
    SOLUTION
      echo "$1" || rev
    DIFFERENT
  end

  def test_keeps_adding_apart_from_subtracting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (( total += 1 ))
    SOLUTION
      (( total -= 1 ))
    DIFFERENT
  end

  def test_keeps_all_arguments_as_separate_words_apart_from_one_word
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "$@"
    SOLUTION
      echo "$*"
    DIFFERENT
  end

  def test_keeps_an_empty_loop_condition_apart_from_an_empty_update
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for ((; i < 3;)); do
        echo "$i"
      done
    SOLUTION
      for ((i < 3;;)); do
        echo "$i"
      done
    DIFFERENT
  end

  def test_keeps_an_empty_loop_start_apart_from_an_empty_condition
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for ((;; i++)); do
        echo "$i"
      done
    SOLUTION
      for ((i++;;)); do
        echo "$i"
      done
    DIFFERENT
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      mkdir "$1" && cd "$1"
    SOLUTION
      mkdir "$1" || cd "$1"
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (( total = (price + tax) * count ))
    SOLUTION
      (( total = price + tax * count ))
    DIFFERENT
  end

  def test_keeps_command_substitution_apart_from_process_substitution
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      lines=$(sort "$1")
    SOLUTION
      lines=<(sort "$1")
    DIFFERENT
  end

  def test_keeps_counting_after_use_apart_from_counting_before_use
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (( total++ ))
    SOLUTION
      (( ++total ))
    DIFFERENT
  end

  def test_keeps_for_apart_from_select
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for word in "$@"; do
        echo "$word"
      done
    SOLUTION
      select word in "$@"; do
        echo "$word"
      done
    DIFFERENT
  end

  def test_keeps_single_brackets_apart_from_double_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      [ "$1" == "yes" ]
    SOLUTION
      [[ "$1" == "yes" ]]
    DIFFERENT
  end

  def test_keeps_the_condition_apart_from_the_body
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if [[ -z $1 ]]; then
        echo "Empty"
        exit 1
      fi
    SOLUTION
      if [[ -z $1 ]]; echo "Empty"; then
        exit 1
      fi
    DIFFERENT
  end

  def test_keeps_the_condition_of_an_elif_apart_from_its_body
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if [[ -z $1 ]]; then
        echo "Empty"
      elif [[ $1 == "a" ]]; then
        echo "A"
        exit 1
      fi
    SOLUTION
      if [[ -z $1 ]]; then
        echo "Empty"
      elif [[ $1 == "a" ]]; echo "A"; then
        exit 1
      fi
    DIFFERENT
  end

  def test_keeps_the_pattern_of_a_regular_expression
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      [[ $1 =~ - ]]
    SOLUTION
      [[ $1 =~ + ]]
    DIFFERENT
  end

  def test_keeps_the_value_given_to_an_option_of_read
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      read -r -d , line
    SOLUTION
      read -r -d ";" line
    DIFFERENT
  end

  def test_keeps_until_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      while read -r line; do
        echo "$line"
      done
    SOLUTION
      until read -r line; do
        echo "$line"
      done
    DIFFERENT
  end
end
