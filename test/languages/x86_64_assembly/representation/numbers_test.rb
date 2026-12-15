require "test_helper"

class X8664AssemblyRepresentationNumbersTest < RosettaTest
  track "x86-64-assembly"

  def test_ignores_binary_numbers_with_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0b101
          ret
    SOLUTION
      count:
          mov rax, 101b
          ret
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0b11
          ret
    SOLUTION
      count:
          mov rax, 3
          ret
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 1000
          ret
    SOLUTION
      count:
          mov rax, 1_000
          ret
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: dq 1e3
    SOLUTION
      rate: dq 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers_with_a_dollar_sign
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0x1F
          ret
    SOLUTION
      count:
          mov rax, $1F
          ret
    SAME
  end

  def test_ignores_hexadecimal_numbers_with_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0x1F
          ret
    SOLUTION
      count:
          mov rax, 1Fh
          ret
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0x1F
          ret
    SOLUTION
      count:
          mov rax, 31
          ret
    SAME
  end

  def test_ignores_octal_numbers_with_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0o17
          ret
    SOLUTION
      count:
          mov rax, 17q
          ret
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 0o17
          ret
    SOLUTION
      count:
          mov rax, 15
          ret
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: dq 1.50
    SOLUTION
      rate: dq 1.5
    SAME
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          mov al, 'a'
          ret
    SOLUTION
      count:
          mov al, 97
          ret
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          mov rax, 10
          ret
    SOLUTION
      count:
          mov rax, 16
          ret
    DIFFERENT
  end

  def test_treats_leading_zeros_as_decimal
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, 10
          ret
    SOLUTION
      count:
          mov rax, 010
          ret
    SAME
  end
end
