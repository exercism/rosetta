require "test_helper"

class JRepresentationNumbersTest < RosettaTest
  track "j"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1.0
    SOLUTION
      rate =: 1
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1e3
    SOLUTION
      rate =: 1000
    SAME
  end

  def test_ignores_negative_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1e_2
    SOLUTION
      rate =: 0.01
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1.50
    SOLUTION
      rate =: 1.5
    SAME
  end

  def test_keeps_a_number_in_a_train_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      leap =: 0 = 4 100 400&|
    SOLUTION
      leap =: 0 = 4 100 401&|
    DIFFERENT
  end

  def test_keeps_complex_numbers_apart_from_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      point =: 1j2
    SOLUTION
      point =: 1 2
    DIFFERENT
  end

  def test_keeps_extended_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit =: 2x
    SOLUTION
      limit =: 2
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit =: _1
    SOLUTION
      limit =: 1
    DIFFERENT
  end

  def test_keeps_number_lists_apart_from_joined_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limits =: 1 2 3
    SOLUTION
      limits =: 1 23
    DIFFERENT
  end

  def test_keeps_rationals_apart_from_decimals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      half =: 1r2
    SOLUTION
      half =: 0.5
    DIFFERENT
  end

  def test_treats_a_bracketed_number_as_a_separate_word
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: 13!:8 (55)
    SOLUTION
      total =: 13!:8 55
    DIFFERENT
  end
end
