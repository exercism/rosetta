require "test_helper"

class BashRepresentationNumbersTest < RosettaTest
  track "bash"

  def test_ignores_hexadecimal_numbers_in_arithmetic
    assert_same_representation <<~SOLUTION, <<~SAME
      (( total = 0x1F ))
    SOLUTION
      (( total = 31 ))
    SAME
  end

  def test_ignores_leading_zeros_in_an_offset
    assert_same_representation <<~SOLUTION, <<~SAME
      echo "${1:01:2}"
    SOLUTION
      echo "${1:1:2}"
    SAME
  end

  def test_ignores_numbers_with_a_base_in_arithmetic
    assert_same_representation <<~SOLUTION, <<~SAME
      (( total = 2#101 ))
    SOLUTION
      (( total = 5 ))
    SAME
  end

  def test_ignores_octal_numbers_in_arithmetic
    assert_same_representation <<~SOLUTION, <<~SAME
      (( total = 010 ))
    SOLUTION
      (( total = 8 ))
    SAME
  end

  def test_keeps_hexadecimal_numbers_outside_arithmetic_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo 0x1F
    SOLUTION
      echo 31
    DIFFERENT
  end

  def test_keeps_numbers_outside_arithmetic_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total=010
    SOLUTION
      total=8
    DIFFERENT
  end

  def test_keeps_the_base_of_a_number_from_a_variable
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      echo $((10#$digit))
    SOLUTION
      echo $((11#$digit))
    DIFFERENT
  end
end
