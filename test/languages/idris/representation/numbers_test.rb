require "test_helper"

class IdrisRepresentationNumbersTest < RosettaTest
  track "idris"

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit : Int
      limit = 1_000
    SOLUTION
      limit : Int
      limit = 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate : Double
      rate = 1.0e3
    SOLUTION
      rate : Double
      rate = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit : Int
      limit = 0x1F
    SOLUTION
      limit : Int
      limit = 31
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate : Double
      rate = 1.50
    SOLUTION
      rate : Double
      rate = 1.5
    SAME
  end

  def test_keeps_doubles_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit : Double
      limit = 1
    SOLUTION
      limit : Double
      limit = 1.0
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit : Int
      limit = 1000
    SOLUTION
      limit : Int
      limit = 100
    DIFFERENT
  end
end
