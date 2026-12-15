require "test_helper"

class Perl5SnippetRulesTest < RosettaTest
  track "perl5"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }



      sub count { 1 }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }

      sub count { 1 }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      my $color = '#ff0000';
      my $text = "# not a comment";
    SOLUTION
      my $color = '#ff0000';
      my $text = "# not a comment";
    SNIPPET
  end

  def test_keeps_other_modules_at_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use List::Util qw(sum);

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      use List::Util qw(sum);

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_keeps_use_strict_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }

      use strict;
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }

      use strict;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub total {
          my ($left, $right) = @_;
          return $left + $right; # The sum
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      #
      # Another comment
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_removes_pod_between_subs
    assert_snippet <<~SOLUTION, <<~SNIPPET
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }

      =pod

      Docs

      =cut

      sub count { 1 }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }

      sub count { 1 }
    SNIPPET
  end

  def test_removes_pod_blocks
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package Counter;

      =head1 NAME

      Counter

      =cut

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_export_list_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      our @EXPORT_OK = qw<
          total
          count
      >;

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_exporter
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use Exporter 'import';
      our @EXPORT = qw(total);
      our @EXPORT_OK = qw(total);

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_feature
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use feature 'say';
      use experimental 'signatures';
      use builtin 'true';

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_no_warnings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      no warnings 'once';

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package Counter;

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_use_strict_and_warnings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use strict;
      use warnings;

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_skips_version
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use v5.36;
      use 5.036;

      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }


    SOLUTION
      sub total {
          my ($left, $right) = @_;
          return $left + $right;
      }
    SNIPPET
  end

  def test_cleans_a_package_with_pragmas_exports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package Leap;

      use v5.36;
      use strict;
      use warnings;
      use Exporter 'import';
      our @EXPORT_OK = qw(is_leap_year);

      # A year is a leap year if it divides by 4, except for century years.
      sub is_leap_year ($year) {
          return 0 if $year % 4;    # Not divisible by 4



          return $year % 100 != 0 || $year % 400 == 0;
      }

      1;
    SOLUTION
      sub is_leap_year ($year) {
          return 0 if $year % 4;

          return $year % 100 != 0 || $year % 400 == 0;
      }

      1;
    SNIPPET
  end

  def test_cleans_a_script_with_pod_comments_and_modules
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env perl
      use strict;
      use warnings;
      use feature 'say';
      use List::Util qw(sum);

      =pod

      Adds up the numbers in a list.

      =cut

      sub total {
          my (@numbers) = @_;
          return sum(@numbers); # The sum
      }

      =head2 average

      Divides the total by the count.

      =cut

      sub average {
          my (@numbers) = @_;
          return total(@numbers) / @numbers;
      }

      1;
    SOLUTION
      use List::Util qw(sum);

      sub total {
          my (@numbers) = @_;
          return sum(@numbers);
      }

      sub average {
          my (@numbers) = @_;
          return total(@numbers) / @numbers;
      }

      1;
    SNIPPET
  end

  def test_cleans_a_package_with_pragmas_and_constants
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package Greeter;

      use strict;
      use warnings;
      no warnings 'once';

      # Builds the greeting
      sub greet {
          my ($name) = @_;
          $name //= 'you';    # Default name

          return "One for $name, one for me.";
      }

      use constant GREETING => 'Hello';

      1;
    SOLUTION
      sub greet {
          my ($name) = @_;
          $name //= 'you';

          return "One for $name, one for me.";
      }

      use constant GREETING => 'Hello';

      1;
    SNIPPET
  end
end
