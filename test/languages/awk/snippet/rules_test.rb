require "test_helper"

class AwkSnippetRulesTest < RosettaTest
  track "awk"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      { print "#" $1 ", " $2 }
    SOLUTION
      { print "#" $1 ", " $2 }
    SNIPPET
  end

  def test_keeps_comments_inside_an_awk_program_in_a_shell_script
    solution = { "basics.sh" => <<~BASICS }
      awk -F: '
        # The first field
        { print $1 }
      ' ./passwd
    BASICS
    assert_snippet solution, <<~SNIPPET
      awk -F: '
        # The first field
        { print $1 }
      ' ./passwd
    SNIPPET
  end

  def test_keeps_hashes_in_regular_expressions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      $1 ~ /#[0-9]+/ { print $1 }
    SOLUTION
      $1 ~ /#[0-9]+/ { print $1 }
    SNIPPET
  end

  def test_keeps_includes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      { print $1 }
      @include "array-utils.awk"
    SOLUTION
      { print $1 }
      @include "array-utils.awk"
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      { count++ } # One more line
    SOLUTION
      { count++ }
    SNIPPET
  end

  def test_removes_comments_from_a_shell_script
    solution = { "basics.sh" => <<~BASICS }
      #!/bin/sh

      ## task 1
      awk -F: '{ print $1 }' ./passwd
    BASICS
    assert_snippet solution, <<~SNIPPET
      awk -F: '{ print $1 }' ./passwd
    SNIPPET
  end

  def test_removes_comments_inside_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      END {
        # The total
        print count
      }
    SOLUTION
      END {
        print count
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Counts the lines
      { count++ }
    SOLUTION
      { count++ }
    SNIPPET
  end

  def test_removes_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/awk -f
      { count++ }
    SOLUTION
      { count++ }
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @include "array-utils.awk"

      { print $1 }
    SOLUTION
      { print $1 }
    SNIPPET
  end

  def test_skips_loads
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @load "ordchr"

      BEGIN { shift = 13 }
    SOLUTION
      BEGIN { shift = 13 }
    SNIPPET
  end

  def test_skips_several_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @include "array-utils.awk"
      @load "ordchr"

      { print $1 }
    SOLUTION
      { print $1 }
    SNIPPET
  end

  def test_removes_comments_and_skips_imports_in_a_line_counter
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/awk -f

      @include "array-utils.awk"
      @load "ordchr"

      # Counts the lines that start with a hash.
      $1 ~ /^#[0-9]+/ { count++ } # One more

      END {
        # The total
        print "Total #: " count
      }
    SOLUTION
      $1 ~ /^#[0-9]+/ { count++ }

      END {
        print "Total #: " count
      }
    SNIPPET
  end

  def test_keeps_an_include_below_code_in_a_shifter
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/awk -f
      # Shifts every letter.

      BEGIN { shift = 13 } # The key

      {
        # Each word on its own line
        for (i = 1; i <= NF; i++) print ord($i) + shift
      }

      @include "array-utils.awk"
    SOLUTION
      BEGIN { shift = 13 }

      {
        for (i = 1; i <= NF; i++) print ord($i) + shift
      }

      @include "array-utils.awk"
    SNIPPET
  end

  def test_skips_an_include_below_a_comment_in_a_sum
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Sums the second column.
      @include "sum.awk"

      {
        total += $2 # Add it up
      }

      END { print "Sum: " total ", #" NR }
    SOLUTION
      {
        total += $2
      }

      END { print "Sum: " total ", #" NR }
    SNIPPET
  end
end
