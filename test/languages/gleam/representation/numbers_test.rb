require "test_helper"

class GleamRepresentationNumbersTest < RosettaTest
  track "gleam"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Int {
        3
      }
    SOLUTION
      pub fn limit() -> Int {
        0b11
      }
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Int {
        1000
      }
    SOLUTION
      pub fn limit() -> Int {
        1_000
      }
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Float {
        1000.0
      }
    SOLUTION
      pub fn limit() -> Float {
        1.0e3
      }
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Int {
        31
      }
    SOLUTION
      pub fn limit() -> Int {
        0x1F
      }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Int {
        15
      }
    SOLUTION
      pub fn limit() -> Int {
        0o17
      }
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn limit() -> Float {
        1.5
      }
    SOLUTION
      pub fn limit() -> Float {
        1.50
      }
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn limit() -> Int {
        1
      }
    SOLUTION
      pub fn limit() -> Int {
        1.0
      }
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn limit() -> Int {
        1000
      }
    SOLUTION
      pub fn limit() -> Int {
        100
      }
    DIFFERENT
  end
end
