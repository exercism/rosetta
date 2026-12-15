require "test_helper"

class MipsRepresentationNumbersTest < RosettaTest
  track "mips"

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: .float 1e3
    SOLUTION
      rate: .float 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          li $v0, 0x1F
          jr $ra
    SOLUTION
      count:
          li $v0, 31
          jr $ra
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          li $v0, 017
          jr $ra
    SOLUTION
      count:
          li $v0, 15
          jr $ra
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      half: .float 1.5
    SOLUTION
      half: .float 1.50
    SAME
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          li $v0, 'A'
          jr $ra
    SOLUTION
      count:
          li $v0, 65
          jr $ra
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          li $v0, 10
          jr $ra
    SOLUTION
      count:
          li $v0, 8
          jr $ra
    DIFFERENT
  end
end
