require "test_helper"

class RakuSnippetRulesTest < RosettaTest
  track "raku"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      my $left = 1;



      my $right = 2;
    SOLUTION
      my $left = 1;

      my $right = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      say "a # b";
    SOLUTION
      say "a # b";
    SNIPPET
  end

  def test_keeps_use_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub add($left, $right) {
          $left + $right
      }

      use Test;
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }

      use Test;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub add($left, $right) {
          $left + $right # The sum
      }
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }
    SNIPPET
  end

  def test_removes_comments_in_the_middle_of_a_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub add($left, $right) {
          $left #`(the first) + $right
      }
    SOLUTION
      sub add($left, $right) {
          $left  + $right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      sub add($left, $right) {
          $left + $right
      }
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }
    SNIPPET
  end

  def test_removes_declarator_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #| Adds two numbers
      sub add($left, $right) {
          $left + $right
      }
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }
    SNIPPET
  end

  def test_removes_pod_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub add($left, $right) {
          $left + $right
      }

      =begin pod
      Adds two numbers.
      =end pod
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }
    SNIPPET
  end

  def test_skips_unit_and_use
    assert_snippet <<~SOLUTION, <<~SNIPPET
      unit module Maths;
      use v6;

      sub add($left, $right) {
          $left + $right
      }
    SOLUTION
      sub add($left, $right) {
          $left + $right
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      my $count = 1;

    SOLUTION
      my $count = 1;
    SNIPPET
  end

  def test_cleans_a_sub_with_pod_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use v6;

      =begin pod
      Builds the sentence for two-fer.
      =end pod

      #| Says who the extra one is for.
      sub two-fer($name = 'you') {
          "One for $name, one for me." # The classic line
      }

      #`( A call to show it )
      say two-fer;
    SOLUTION
      sub two-fer($name = 'you') {
          "One for $name, one for me."
      }

      say two-fer;
    SNIPPET
  end

  def test_cleans_a_class_with_use_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      unit class Counter;

      use Test;

      # The current count.
      has $!count = 0;

      method increment() {
          $!count++; # One more
          $!count
      }


    SOLUTION
      has $!count = 0;

      method increment() {
          $!count++;
          $!count
      }
    SNIPPET
  end

  def test_skips_the_semicolons_after_skipped_statements
    assert_snippet <<~SOLUTION, <<~SNIPPET
      unit module Leap;
      use Test;

      sub f { }
    SOLUTION
      sub f { }
    SNIPPET
  end

  def test_cleans_a_module_with_use_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      unit module Leap;

      use v6;
      use Test;

      # Checks whether a year is a leap year.
      sub is-leap-year(Int $year --> Bool) is export {
          $year %% 4 && ($year % 100 != 0 || $year %% 400) # the rule
      }



      sub century($year) { $year div 100 }
    SOLUTION
      sub is-leap-year(Int $year --> Bool) is export {
          $year %% 4 && ($year % 100 != 0 || $year %% 400)
      }

      sub century($year) { $year div 100 }
    SNIPPET
  end
end
