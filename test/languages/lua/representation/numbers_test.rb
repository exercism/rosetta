require "test_helper"

class LuaRepresentationNumbersTest < RosettaTest
  track "lua"

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 1000.0
    SOLUTION
      local limit = 1e3
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 31
    SOLUTION
      local limit = 0x1F
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 10
    SOLUTION
      local limit = 010
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      local limit = 1.5
    SOLUTION
      local limit = 1.50
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local limit = 1
    SOLUTION
      local limit = 1.0
    DIFFERENT
  end

  def test_keeps_hexadecimal_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      local letter = "\x41"
    SOLUTION
      local letter = "A"
    DIFFERENT
  end
end
