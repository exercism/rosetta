require "test_helper"

class Arm64AssemblyRepresentationNumbersTest < RosettaTest
  track "arm64-assembly"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov x0, #0b11
          ret
    SOLUTION
      count:
          mov x0, #3
          ret
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: .double 1.0e3
    SOLUTION
      rate: .double 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov x0, #0x1F
          ret
    SOLUTION
      count:
          mov x0, #31
          ret
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov x0, #017
          ret
    SOLUTION
      count:
          mov x0, #15
          ret
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: .double 1.50
    SOLUTION
      rate: .double 1.5
    SAME
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter:
          mov w0, #'a'
          ret
    SOLUTION
      letter:
          mov w0, #97
          ret
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          mov x0, #10
          ret
    SOLUTION
      count:
          mov x0, #8
          ret
    DIFFERENT
  end
end
