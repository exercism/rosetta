require "test_helper"

class RakuRepresentationNumbersTest < RosettaTest
  track "raku"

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

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 0x1F;
    SOLUTION
      my $limit = 31;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      my $limit = 0o17;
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

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $limit = 1000;
    SOLUTION
      my $limit = 100;
    DIFFERENT
  end

  def test_keeps_nums_apart_from_rats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $ratio = 1e0;
    SOLUTION
      my $ratio = 1.0;
    DIFFERENT
  end

  def test_keeps_rats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $ratio = 1.0;
    SOLUTION
      my $ratio = 1;
    DIFFERENT
  end
end
