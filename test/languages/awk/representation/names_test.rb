require "test_helper"

class AwkRepresentationNamesTest < RosettaTest
  track "awk"

  def test_keeps_awks_own_variables
    assert_names(
      <<~SOLUTION,
        BEGIN { FS = "," }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[FS]
    )
  end

  def test_keeps_built_in_functions
    assert_names(
      <<~SOLUTION,
        { print toupper($1) }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[toupper]
    )
  end

  def test_keeps_functions_from_loaded_extensions
    assert_names(
      <<~SOLUTION,
        @load "ordchr"
        { print ord($1) }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[ord]
    )
  end

  def test_keeps_procinfo
    assert_names(
      <<~SOLUTION,
        BEGIN { PROCINFO["sorted_in"] = "@ind_num_asc" }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[PROCINFO]
    )
  end

  def test_keeps_variables_that_are_never_assigned
    assert_names(
      <<~SOLUTION,
        { print name }
      SOLUTION
      placeholders: %w[],
      unchanged: %w[name]
    )
  end

  def test_renames_arrays_filled_by_match
    assert_names(
      <<~SOLUTION,
        { match($0, /[0-9]+/, found) }
      SOLUTION
      placeholders: %w[found],
      unchanged: %w[match]
    )
  end

  def test_renames_arrays_filled_by_patsplit
    assert_names(
      <<~SOLUTION,
        { patsplit($0, words, /[a-z]+/) }
      SOLUTION
      placeholders: %w[words],
      unchanged: %w[patsplit]
    )
  end

  def test_renames_arrays_filled_by_split
    assert_names(
      <<~SOLUTION,
        { split($0, parts, ",") }
      SOLUTION
      placeholders: %w[parts],
      unchanged: %w[split]
    )
  end

  def test_renames_arrays_sorted_by_asort
    assert_names(
      <<~SOLUTION,
        END { asort(words, sorted) }
      SOLUTION
      placeholders: %w[words sorted],
      unchanged: %w[asort]
    )
  end

  def test_renames_arrays_sorted_by_asorti
    assert_names(
      <<~SOLUTION,
        END { asorti(words, sorted) }
      SOLUTION
      placeholders: %w[words sorted],
      unchanged: %w[asorti]
    )
  end

  def test_renames_arrays_with_an_index
    assert_names(
      <<~SOLUTION,
        { seen[$1] = 1 }
      SOLUTION
      placeholders: %w[seen],
      unchanged: %w[]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        BEGIN { name = "you" }
        END { print name }
      SOLUTION
      placeholders: %w[name],
      unchanged: %w[]
    )
  end

  def test_renames_deleted_arrays
    assert_names(
      <<~SOLUTION,
        END { delete seen }
      SOLUTION
      placeholders: %w[seen],
      unchanged: %w[]
    )
  end

  def test_renames_function_parameters
    assert_names(
      <<~SOLUTION,
        function area(width, height) { return width * height }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        function divisible(year, n) { return year % n == 0 }
        { print divisible($1, 4) }
      SOLUTION
      placeholders: %w[divisible year n],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        END { for (key in seen) print key }
      SOLUTION
      placeholders: %w[key],
      unchanged: %w[seen]
    )
  end

  def test_renames_separators_filled_by_split
    assert_names(
      <<~SOLUTION,
        { split($0, parts, ",", seps) }
      SOLUTION
      placeholders: %w[parts seps],
      unchanged: %w[split]
    )
  end

  def test_renames_variables_changed_by_an_operator
    assert_names(
      <<~SOLUTION,
        { total += $1 }
        END { print total }
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_variables_changed_by_gsub
    assert_names(
      <<~SOLUTION,
        { gsub(/a/, "b", word) }
      SOLUTION
      placeholders: %w[word],
      unchanged: %w[gsub]
    )
  end

  def test_renames_variables_changed_by_sub
    assert_names(
      <<~SOLUTION,
        { sub(/a/, "b", word) }
      SOLUTION
      placeholders: %w[word],
      unchanged: %w[sub]
    )
  end

  def test_renames_variables_read_by_getline
    assert_names(
      <<~SOLUTION,
        BEGIN { while ((getline line < "words.txt") > 0) print line }
      SOLUTION
      placeholders: %w[line],
      unchanged: %w[]
    )
  end

  def test_renames_variables_that_are_counted
    assert_names(
      <<~SOLUTION,
        { count++ }
        END { print count }
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end
end
