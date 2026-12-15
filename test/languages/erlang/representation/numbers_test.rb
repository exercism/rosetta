require "test_helper"

class ErlangRepresentationNumbersTest < RosettaTest
  track "erlang"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit() -> 2#11.
    SOLUTION
      limit() -> 3.
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit() -> 1_000.
    SOLUTION
      limit() -> 1000.
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit() -> 1.0e3.
    SOLUTION
      limit() -> 1000.0.
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit() -> 16#1F.
    SOLUTION
      limit() -> 31.
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit() -> 8#17.
    SOLUTION
      limit() -> 15.
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate() -> 1.50.
    SOLUTION
      rate() -> 1.5.
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit() -> 1.
    SOLUTION
      limit() -> 1.0.
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit() -> 100.
    SOLUTION
      limit() -> 1000.
    DIFFERENT
  end
end
