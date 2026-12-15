require "test_helper"

class OdinRepresentationLiteralsTest < RosettaTest
  track "odin"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT :: 0b11
    SOLUTION
      LIMIT :: 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT :: 1_000
    SOLUTION
      LIMIT :: 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      RATE :: 1e3
    SOLUTION
      RATE :: 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT :: 0x1F
    SOLUTION
      LIMIT :: 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT :: 0o17
    SOLUTION
      LIMIT :: 15
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      NAME :: "you"
    SOLUTION
      NAME :: `you`
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      LETTER :: "A"
    SOLUTION
      LETTER :: "\x41"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      GAP :: "a	b"
    SOLUTION
      GAP :: "a\tb"
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      RATE :: 1.50
    SOLUTION
      RATE :: 1.5
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      LETTER :: 'a'
    SOLUTION
      LETTER :: "a"
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      SEPARATOR :: ','
    SOLUTION
      SEPARATOR :: ';'
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      RATE :: 1.0
    SOLUTION
      RATE :: 1
    DIFFERENT
  end

  def test_keeps_high_byte_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      BYTE :: "\xff"
    SOLUTION
      BYTE :: "\xfe"
    DIFFERENT
  end

  def test_keeps_raw_string_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      BREAK :: `a\n`
    SOLUTION
      BREAK :: "a\n"
    DIFFERENT
  end
end
