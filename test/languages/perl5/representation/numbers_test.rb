require "test_helper"

class Perl5RepresentationNumbersTest < RosettaTest
  track "perl5"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 0b11;
    SOLUTION
      my $limit = 3;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 1_000;
    SOLUTION
      my $limit = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      my $ratio = 1e3;
    SOLUTION
      my $ratio = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 0x1F;
    SOLUTION
      my $limit = 31;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 017;
    SOLUTION
      my $limit = 15;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      my $ratio = 1.50;
    SOLUTION
      my $ratio = 1.5;
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $count = 1.0;
    SOLUTION
      my $count = 1;
    DIFFERENT
  end

  def test_keeps_octal_apart_from_decimal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $count = 017;
    SOLUTION
      my $count = 17;
    DIFFERENT
  end

  def test_keeps_string_and_number_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $same = $name eq 'a';
    SOLUTION
      my $same = $name == 'a';
    DIFFERENT
  end

  def test_keeps_strings_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $count = '1';
    SOLUTION
      my $count = 1;
    DIFFERENT
  end
end
