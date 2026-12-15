require "test_helper"

class ElmRepresentationNumbersTest < RosettaTest
  track "elm"

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit =
          1.5e1
    SOLUTION
      limit =
          15.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    solution = <<~SOLUTION
      limit =
          0x1F
    SOLUTION
    assert_same_representation solution, <<~SAME
      limit =
          31
    SAME
    refute_same_representation solution, <<~DIFFERENT
      limit =
          0x1E
    DIFFERENT
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      ratio =
          1.50
    SOLUTION
      ratio =
          1.5
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit =
          1.0
    SOLUTION
      limit =
          1
    DIFFERENT
  end
end
