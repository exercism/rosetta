require "test_helper"

class PrologRepresentationNumbersTest < RosettaTest
  track "prolog"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit(0b11).
    SOLUTION
      limit(3).
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit(1_000).
    SOLUTION
      limit(1000).
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate(1.0e3).
    SOLUTION
      rate(1000.0).
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit(0x1F).
    SOLUTION
      limit(31).
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit(0o17).
    SOLUTION
      limit(15).
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate(1.50).
    SOLUTION
      rate(1.5).
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit(1).
    SOLUTION
      limit(1.0).
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart_from_negation
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit(-1).
    SOLUTION
      limit(- 1).
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit(100).
    SOLUTION
      limit(1000).
    DIFFERENT
  end

  def test_keeps_postfix_operators_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      later(Date, Next) :- date_add(Date, 7 days, Next).
    SOLUTION
      later(Date, Next) :- date_add(Date, 7, Next).
    DIFFERENT
  end
end
