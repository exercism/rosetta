require "test_helper"

class VimscriptRepresentationLiteralsTest < RosettaTest
  track "vimscript"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 0b11
    SOLUTION
      let count = 3
    SAME
  end

  def test_ignores_doubled_single_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      let message = 'it''s'
    SOLUTION
      let message = "it's"
    SAME
  end

  def test_ignores_escaped_backslashes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      let message = 'a\n'
    SOLUTION
      let message = "a\\n"
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let message = "say \"hi\""
    SOLUTION
      let message = 'say "hi"'
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1.0e3
    SOLUTION
      let ratio = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 0x1F
    SOLUTION
      let count = 31
    SAME
  end

  def test_ignores_literal_dictionary_syntax
    assert_same_representation <<~'SOLUTION', <<~SAME
      let person = #{name: 1}
    SOLUTION
      let person = {'name': 1}
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = 017
    SOLUTION
      let count = 15
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = 'Hello'
    SOLUTION
      let greeting = "Hello"
    SAME
  end

  def test_ignores_space_after_a_sign
    assert_same_representation <<~SOLUTION, <<~SAME
      let count = -1
    SOLUTION
      let count = - 1
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let message = "a\tb"
    SOLUTION
      let message = 'a	b'
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      let ratio = 1.50
    SOLUTION
      let ratio = 1.5
    SAME
  end

  def test_keeps_bare_dictionary_keys_apart_from_literal_dictionaries
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let person = #{name: 1}
    SOLUTION
      let person = {name: 1}
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let ratio = 1.0
    SOLUTION
      let ratio = 1
    DIFFERENT
  end

  def test_keeps_hexadecimal_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let message = "a\x41"
    SOLUTION
      let message = "ax41"
    DIFFERENT
  end

  def test_keeps_octal_numbers_apart_from_decimal
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let count = 010
    SOLUTION
      let count = 10
    DIFFERENT
  end

  def test_keeps_single_quoted_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      let message = 'a\n'
    SOLUTION
      let message = "a\n"
    DIFFERENT
  end
end
