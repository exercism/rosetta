require "test_helper"

class UnisonRepresentationNumbersTest < RosettaTest
  track "unison"

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate : Float
      rate = 1e3
    SOLUTION
      rate : Float
      rate = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit : Nat
      limit = 0x1F
    SOLUTION
      limit : Nat
      limit = 31
    SAME
  end

  def test_ignores_negative_zero
    assert_same_representation <<~SOLUTION, <<~SAME
      offset : Int
      offset = -0
    SOLUTION
      offset : Int
      offset = +0
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate : Float
      rate = 1.50
    SOLUTION
      rate : Float
      rate = 1.5
    SAME
  end

  def test_keeps_nats_apart_from_floats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit : Nat
      limit = 1
    SOLUTION
      limit : Float
      limit = 1.0
    DIFFERENT
  end

  def test_keeps_nats_apart_from_ints
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit : Nat
      limit = 1
    SOLUTION
      limit : Int
      limit = +1
    DIFFERENT
  end

  def test_keeps_positive_ints_apart_from_negative_ints
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      offset : Int
      offset = +1
    SOLUTION
      offset : Int
      offset = -1
    DIFFERENT
  end
end
