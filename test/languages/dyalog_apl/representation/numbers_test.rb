require "test_helper"

class DyalogAplRepresentationNumbersTest < RosettaTest
  track "dyalog-apl"

  def test_ignores_case_of_complex_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      point←1j2 3J¯4.0
    SOLUTION
      point←1J2 3J¯4
    SAME
  end

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      rate←1.0
    SOLUTION
      rate←1
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate←1E3
    SOLUTION
      rate←1000
    SAME
  end

  def test_ignores_negative_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate←1e¯2
    SOLUTION
      rate←0.01
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate←1.50
    SOLUTION
      rate←1.5
    SAME
  end

  def test_keeps_complex_numbers_apart_from_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      point←1J2
    SOLUTION
      point←1 2
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit←¯1
    SOLUTION
      limit←1
    DIFFERENT
  end

  def test_keeps_number_lists_apart_from_joined_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limits←1 2 3
    SOLUTION
      limits←1 23
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      leap←0=4 100 400|year
    SOLUTION
      leap←0=4 100 401|year
    DIFFERENT
  end

  def test_ignores_a_missing_zero_after_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      rate←1.
    SOLUTION
      rate←1.0
    SAME
  end
end
