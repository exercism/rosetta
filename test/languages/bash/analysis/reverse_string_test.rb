require "test_helper"

class BashReverseStringAnalysisTest < RosettaTest
  track "bash"
  exercise "reverse-string"

  def test_allows_a_function_called_rev_run_by_a_variable
    assert_comments [], <<~SOLUTION
      rev() {
        echo "$1"
      }
      tool=rev
      $tool "$1"
    SOLUTION
  end

  def test_allows_a_function_called_rev
    assert_comments [], <<~SOLUTION
      rev() {
        echo "$1"
      }
      rev "$1"
    SOLUTION
  end

  def test_allows_a_variable_called_rev
    assert_comments [], <<~SOLUTION
      rev=""
      for ((i = ${#1} - 1; i >= 0; i--)); do
        rev+="${1:i:1}"
      done
      echo "$rev"
    SOLUTION
  end

  def test_allows_a_variable_set_to_another_command
    assert_comments [], <<~SOLUTION
      tool=tac
      echo "$1" | $tool
    SOLUTION
  end

  def test_allows_rev_built_from_pieces
    assert_comments [], <<~SOLUTION
      tool=r
      tool+=ev
      echo "$1" | $tool
    SOLUTION
  end

  def test_allows_rev_run_by_eval
    assert_comments [], <<~SOLUTION
      eval "rev <<< $1"
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      #!/usr/bin/env bash

      reversed=""
      for ((i = ${#1} - 1; i >= 0; i--)); do
        reversed+="${1:i:1}"
      done
      echo "$reversed"
    SOLUTION
  end

  def test_has_rev_as_an_argument
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      echo rev
    SOLUTION
  end

  def test_leaves_in_boilerplate_comment
    assert_comments ["bash.general.boilerplate_comment (actionable)"], <<~SOLUTION
      #!/usr/bin/env bash

      # *** PLEASE REMOVE THESE COMMENTS BEFORE SUBMITTING YOUR SOLUTION ***
      reversed=""
      for ((i = ${#1} - 1; i >= 0; i--)); do
        reversed+="${1:i:1}"
      done
      echo "$reversed"
    SOLUTION
  end

  def test_uses_rev_after_command_with_a_function_called_rev
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      rev() {
        echo "$1"
      }
      command rev <<< "$1"
    SOLUTION
  end

  def test_uses_rev_after_command
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      command rev <<< "$1"
    SOLUTION
  end

  def test_uses_rev_after_env
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      echo "$1" | env LC_ALL=C rev
    SOLUTION
  end

  def test_uses_rev_after_nohup
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      nohup rev <<< "$1"
    SOLUTION
  end

  def test_uses_rev_as_an_argument
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      echo "$1" | xargs -n 1 rev
    SOLUTION
  end

  def test_uses_rev_by_its_path
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      echo "$1" | /usr/bin/rev
    SOLUTION
  end

  def test_uses_rev_in_a_command_substitution
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      reversed=$(rev <<< "$1")
      echo "$reversed"
    SOLUTION
  end

  def test_uses_rev_in_a_pipe
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      echo "$1" | rev
    SOLUTION
  end

  def test_uses_rev_named_by_a_declared_variable
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      declare tool=rev
      echo "$1" | $tool
    SOLUTION
  end

  def test_uses_rev_named_by_a_quoted_variable
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      tool=rev
      "$tool" <<< "$1"
    SOLUTION
  end

  def test_uses_rev_named_by_a_variable_in_braces
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      tool=rev
      echo "$1" | ${tool}
    SOLUTION
  end

  def test_uses_rev_named_by_a_variable_set_in_quotes
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      tool='rev'
      echo "$1" | $tool
    SOLUTION
  end

  def test_uses_rev_named_by_a_variable
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      tool=rev
      echo "$1" | $tool
    SOLUTION
  end

  def test_uses_rev_with_a_herestring
    assert_comments ["bash.reverse-string.uses_rev (actionable)"], <<~SOLUTION
      rev <<< "$1"
    SOLUTION
  end
end
