require "test_helper"

class Perl5RepresentationRulesTest < RosettaTest
  track "perl5"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      sub greet { my $name = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # One
      my $count = 1; # Two
    SOLUTION
      my $count = 1;
    SAME
  end

  def test_drops_strict_and_warnings
    assert_same_representation <<~SOLUTION, <<~SAME
      use strict;
      use warnings;
      no strict 'refs';
      no warnings 'recursion';
      my $count = 1;
    SOLUTION
      my $count = 1;
    SAME
  end

  def test_ignores_foreach_and_for
    assert_same_representation <<~SOLUTION, <<~SAME
      foreach my $item (@items) { say $item }
    SOLUTION
      for my $item (@items) { say $item }
    SAME
  end

  def test_ignores_layout_in_given_and_when
    assert_same_representation <<~SOLUTION, <<~SAME
      given ($count) { when (1) { say 1 } default { say 0 } }
    SOLUTION
      given ($count) {
        when (1) { say 1 }
        default { say 0 }
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      sub greet {

        return   'Hi'

      }
    SOLUTION
      sub greet { return 'Hi' }
    SAME
  end

  def test_ignores_the_arrow_between_subscripts
    assert_same_representation <<~SOLUTION, <<~SAME
      my $cell = $grid->[0]->[1];
    SOLUTION
      my $cell = $grid->[0][1];
    SAME
  end

  def test_ignores_the_last_semicolon_in_a_block
    assert_same_representation <<~SOLUTION, <<~SAME
      sub greet { return 'Hi'; }
    SOLUTION
      sub greet { return 'Hi' }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      my %scores = (alice => 1, bob => 2,);
    SOLUTION
      my %scores = (alice => 1, bob => 2);
    SAME
  end

  def test_keeps_a_loop_variable_with_my_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for my $item (@items) { say $item }
    SOLUTION
      for $item (@items) { say $item }
    DIFFERENT
  end

  def test_keeps_ampersand_calls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      &greet;
    SOLUTION
      greet();
    DIFFERENT
  end

  def test_keeps_array_slices_apart_from_hash_slices
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my @pair = @items[0, 1];
    SOLUTION
      my @pair = @items{0, 1};
    DIFFERENT
  end

  def test_keeps_calls_before_a_fat_comma_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my %scores = (alice => 1);
    SOLUTION
      my %scores = (alice(), 1);
    DIFFERENT
  end

  def test_keeps_prefix_and_postfix_increments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $count++;
    SOLUTION
      ++$count;
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_c_style_for_header_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (;; $count++) { say 1 }
    SOLUTION
      for ($count++;;) { say 1 }
    DIFFERENT
  end

  def test_keeps_when_apart_from_default
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      given ($count) { when (1) { say 1 } }
    SOLUTION
      given ($count) { default { say 1 } }
    DIFFERENT
  end

  def test_keeps_when_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      given ($count) { when (1) { say 1 } }
    SOLUTION
      given ($count) { when (2) { say 1 } }
    DIFFERENT
  end
end
