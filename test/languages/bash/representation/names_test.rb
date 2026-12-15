require "test_helper"

class BashRepresentationNamesTest < RosettaTest
  track "bash"

  def test_keeps_bash_rematch
    assert_names(
      <<~SOLUTION,
        [[ $1 =~ ^([0-9]+)$ ]] && echo "${BASH_REMATCH[1]}"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[BASH_REMATCH echo]
    )
  end

  def test_keeps_bashs_own_variables
    assert_names(
      <<~SOLUTION,
        IFS=, read -r first second <<< "$1"
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[IFS read]
    )
  end

  def test_keeps_bashs_own_variables_set_for_one_command
    assert_names(
      <<~SOLUTION,
        LC_ALL=C sort "$1"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[LC_ALL sort]
    )
  end

  def test_keeps_commands_that_the_solution_does_not_define
    assert_names(
      <<~SOLUTION,
        echo "$1" | tr a-z A-Z
      SOLUTION
      placeholders: %w[],
      unchanged: %w[echo tr]
    )
  end

  def test_keeps_functions_from_sourced_files
    assert_names(
      <<~SOLUTION,
        source ./utils.bash
        die "No name given"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[die]
    )
  end

  def test_keeps_positional_parameters
    assert_names(
      <<~SOLUTION,
        echo "$1"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[echo 1]
    )
  end

  def test_keeps_variables_that_are_never_assigned
    assert_names(
      <<~SOLUTION,
        echo "$name"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[echo name]
    )
  end

  def test_renames_arithmetic_loop_variables
    assert_names(
      <<~SOLUTION,
        for ((i = 0; i < 3; i++)); do
          echo "$i"
        done
      SOLUTION
      placeholders: %w[i],
      unchanged: %w[echo]
    )
  end

  def test_renames_arrays_that_are_added_to
    assert_names(
      <<~SOLUTION,
        words+=("$1")
      SOLUTION
      placeholders: %w[words],
      unchanged: %w[]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        total=0
        echo "$total"
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[echo]
    )
  end

  def test_renames_declared_variables
    assert_names(
      <<~SOLUTION,
        declare -A counts
        counts[a]=1
      SOLUTION
      placeholders: %w[counts],
      unchanged: %w[declare]
    )
  end

  def test_renames_exported_names
    assert_names(
      <<~SOLUTION,
        export total=1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[export]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        greet() {
          echo "Hello, $1"
        }
        greet "$1"
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[echo]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        local total=$1
        echo "$total"
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[local echo]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for word in "$@"; do
          echo "$word"
        done
      SOLUTION
      placeholders: %w[word],
      unchanged: %w[echo]
    )
  end

  def test_renames_readonly_variables
    assert_names(
      <<~SOLUTION,
        readonly total=1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[readonly]
    )
  end

  def test_renames_variables_changed_in_arithmetic
    assert_names(
      <<~SOLUTION,
        (( total += $1 ))
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_variables_counted_before_use
    assert_names(
      <<~SOLUTION,
        (( --count ))
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_filled_by_getopts
    assert_names(
      <<~SOLUTION,
        getopts "ab:" option
      SOLUTION
      placeholders: %w[option],
      unchanged: %w[getopts]
    )
  end

  def test_renames_variables_filled_by_mapfile
    assert_names(
      <<~SOLUTION,
        mapfile -t lines < input.txt
      SOLUTION
      placeholders: %w[lines],
      unchanged: %w[mapfile]
    )
  end

  def test_renames_variables_filled_by_printf
    assert_names(
      <<~SOLUTION,
        printf -v padded "%03d" "$1"
      SOLUTION
      placeholders: %w[padded],
      unchanged: %w[printf]
    )
  end

  def test_renames_variables_filled_by_read
    assert_names(
      <<~SOLUTION,
        read -r -d , first second
        echo "$first $second"
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[read echo]
    )
  end

  def test_renames_variables_filled_by_readarray
    assert_names(
      <<~SOLUTION,
        readarray -t lines < input.txt
      SOLUTION
      placeholders: %w[lines],
      unchanged: %w[readarray]
    )
  end

  def test_renames_variables_that_are_counted
    assert_names(
      <<~SOLUTION,
        (( count++ ))
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_that_are_declared_without_a_value
    assert_names(
      <<~SOLUTION,
        local total
        total=$1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[local]
    )
  end

  def test_renames_variables_used_as_an_array_index
    assert_names(
      <<~SOLUTION,
        letters=(a b c)
        i=1
        echo "${letters[i]}"
      SOLUTION
      placeholders: %w[letters i],
      unchanged: %w[echo]
    )
  end

  def test_renames_variables_used_as_an_offset
    assert_names(
      <<~SOLUTION,
        start=1
        echo "${1:start:2}"
      SOLUTION
      placeholders: %w[start],
      unchanged: %w[echo]
    )
  end
end
