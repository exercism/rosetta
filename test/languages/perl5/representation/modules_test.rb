require "test_helper"

class Perl5RepresentationModulesTest < RosettaTest
  track "perl5"

  def test_drops_export_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      our @EXPORT = qw(total);
      our @EXPORT_OK = qw(total);
      our %EXPORT_TAGS = (all => [qw(total)]);
      sub total { 1 }
    SOLUTION
      sub total { 1 }
    SAME
  end

  def test_drops_pod
    assert_same_representation <<~SOLUTION, <<~SAME
      =pod

      Docs

      =cut

      my $count = 1;

      =head1 NAME

      Counter

      =cut
    SOLUTION
      my $count = 1;
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require POSIX;
      my $count = 1;
    SOLUTION
      my $count = 1;
    SAME
  end

  def test_drops_use_lib
    assert_same_representation <<~SOLUTION, <<~SAME
      use lib '.';
      my $count = 1;
    SOLUTION
      my $count = 1;
    SAME
  end

  def test_drops_use_of_modules_with_a_version
    assert_same_representation <<~SOLUTION, <<~SAME
      use List::Util 1.45;
      my $total = List::Util::sum(@items);
    SOLUTION
      my $total = List::Util::sum(@items);
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use List::Util qw(sum);
      use POSIX;
      my $total = sum(@items);
    SOLUTION
      my $total = sum(@items);
    SAME
  end

  def test_keeps_feature_pragmas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use feature 'say';
      say 1;
    SOLUTION
      say 1;
    DIFFERENT
  end

  def test_keeps_integer_pragma
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use integer;
      my $half = 1 / 2;
    SOLUTION
      my $half = 1 / 2;
    DIFFERENT
  end

  def test_keeps_version_pragmas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      use v5.38;
      say 1;
    SOLUTION
      say 1;
    DIFFERENT
  end
end
