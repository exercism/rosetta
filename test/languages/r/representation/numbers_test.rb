require "test_helper"

class RRepresentationNumbersTest < RosettaTest
  track "r"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count <- 1.0
    SOLUTION
      count <- 1
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      size <- 1e3
    SOLUTION
      size <- 1000
    SAME
  end

  def test_ignores_hexadecimal_integers
    assert_same_representation <<~SOLUTION, <<~SAME
      mask <- 0x10L
    SOLUTION
      mask <- 16L
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      mask <- 0x10
    SOLUTION
      mask <- 16
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      price <- 1.50
    SOLUTION
      price <- 1.5
    SAME
  end

  def test_keeps_complex_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count <- 1i
    SOLUTION
      count <- 1
    DIFFERENT
  end

  def test_keeps_doubles_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count <- 1L
    SOLUTION
      count <- 1
    DIFFERENT
  end

  def test_keeps_hexadecimal_escapes_as_written
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      letter <- "\x41"
    SOLUTION
      letter <- "A"
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count <- 1000
    SOLUTION
      count <- 100
    DIFFERENT
  end
end
