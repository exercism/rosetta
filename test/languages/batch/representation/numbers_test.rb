require "test_helper"

class BatchRepresentationNumbersTest < RosettaTest
  track "batch"

  def test_ignores_hexadecimal_numbers_in_sums
    assert_same_representation <<~SOLUTION, <<~SAME
      set /a total=0x10
    SOLUTION
      set /a total=16
    SAME
  end

  def test_ignores_octal_numbers_in_sums
    assert_same_representation <<~SOLUTION, <<~SAME
      set /a total=010
    SOLUTION
      set /a total=8
    SAME
  end

  def test_keeps_octal_numbers_apart_from_decimal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      set /a total=10
    SOLUTION
      set /a total=010
    DIFFERENT
  end
end
