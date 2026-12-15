require "test_helper"

class SMLRepresentationNumbersTest < RosettaTest
  track "sml"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val count = 0b11
    SOLUTION
      val count = 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      val count = 1_000
    SOLUTION
      val count = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      val price = 1e3
    SOLUTION
      val price = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      val count = 0x1F
    SOLUTION
      val count = 31
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      val price = 2.50
    SOLUTION
      val price = 2.5
    SAME
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val count = ~1
    SOLUTION
      val count = 1
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val count = 1
    SOLUTION
      val count = 2
    DIFFERENT
  end

  def test_keeps_reals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val count = 1
    SOLUTION
      val count = 1.0
    DIFFERENT
  end

  def test_keeps_words_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val count = 0w1
    SOLUTION
      val count = 1
    DIFFERENT
  end

  def test_treats_infix_without_precedence_as_zero
    assert_same_representation <<~SOLUTION, <<~SAME
      infix |>
      val total = left |> right
    SOLUTION
      infix 0 |>
      val total = left |> right
    SAME
  end

  def test_treats_leading_zeros_as_decimal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val count = 010
    SOLUTION
      val count = 8
    DIFFERENT
  end
end
