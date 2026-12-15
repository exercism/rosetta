require "test_helper"

class RakuRepresentationNamesTest < RosettaTest
  track "raku"

  def test_keeps_core_subs
    assert_names(
      <<~SOLUTION,
        sub show($value) { say $value }
      SOLUTION
      placeholders: %w[show $value],
      unchanged: %w[say]
    )
  end

  def test_keeps_methods_of_values
    assert_names(
      <<~SOLUTION,
        sub total($items) { $items.sum }
      SOLUTION
      placeholders: %w[total $items],
      unchanged: %w[sum]
    )
  end

  def test_keeps_named_parameters
    assert_names(
      <<~SOLUTION,
        sub area(:$size) { $size }
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[size]
    )
  end

  def test_keeps_public_attributes
    assert_names(
      <<~SOLUTION,
        class Box {
            has $.size;
        }
      SOLUTION
      placeholders: %w[Box],
      unchanged: %w[size]
    )
  end

  def test_renames_variables_used_in_strings
    assert_names(
      <<~SOLUTION,
        sub greet($name) { "Hello $name" }
      SOLUTION
      placeholders: %w[greet $name],
      unchanged: %w[]
    )
  end

  def test_renames_arrays
    assert_names(
      <<~SOLUTION,
        my @items = 1, 2;
        say @items;
      SOLUTION
      placeholders: %w[@items],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter { }
        say Counter.new;
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[]
    )
  end

  def test_renames_code_variables
    assert_names(
      <<~SOLUTION,
        my &square = -> $number { $number * $number };
        say &square;
      SOLUTION
      placeholders: %w[&square $number],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        constant LIMIT = 10;
        say LIMIT;
      SOLUTION
      placeholders: %w[LIMIT],
      unchanged: %w[]
    )
  end

  def test_renames_hashes
    assert_names(
      <<~SOLUTION,
        my %totals = a => 1;
        say %totals;
      SOLUTION
      placeholders: %w[%totals],
      unchanged: %w[]
    )
  end

  def test_renames_methods_named_like_core_ones
    assert_names(
      <<~SOLUTION,
        method sum() { 1 }
      SOLUTION
      placeholders: %w[sum],
      unchanged: %w[]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Greeter {
            method greet() { 1 }
        }
      SOLUTION
      placeholders: %w[Greeter greet],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        unit module Maths;
        say 1;
      SOLUTION
      placeholders: %w[Maths],
      unchanged: %w[say]
    )
  end

  def test_renames_parameters_of_pointy_blocks
    assert_names(
      <<~SOLUTION,
        for @items -> $item { say $item }
      SOLUTION
      placeholders: %w[$item],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        sub add($left, $right) { $left + $right }
      SOLUTION
      placeholders: %w[add $left $right],
      unchanged: %w[]
    )
  end

  def test_renames_private_attributes
    assert_names(
      <<~SOLUTION,
        class Counter {
            has $!count;
            method show() { $!count }
        }
      SOLUTION
      placeholders: %w[Counter $!count show],
      unchanged: %w[]
    )
  end

  def test_renames_scalar_variables
    assert_names(
      <<~SOLUTION,
        my $count = 1;
        say $count;
      SOLUTION
      placeholders: %w[$count],
      unchanged: %w[]
    )
  end

  def test_renames_sigilless_variables
    assert_names(
      <<~'SOLUTION',
        my \total = 1;
        say total;
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_subs
    assert_names(
      <<~SOLUTION,
        sub greet() { 1 }
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_lists
    assert_names(
      <<~SOLUTION,
        my ($first, $second) = 1, 2;
        say $first + $second;
      SOLUTION
      placeholders: %w[$first $second],
      unchanged: %w[]
    )
  end
end
