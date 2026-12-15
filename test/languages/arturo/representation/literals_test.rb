require "test_helper"

class ArturoRepresentationLiteralsTest < RosettaTest
  track "arturo"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      mask: 3
    SOLUTION
      mask: 0b11
    SAME
  end

  def test_ignores_braces_around_a_string
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting: "hello"
    SOLUTION
      greeting: {hello}
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit: 1000.0
    SOLUTION
      limit: 1e3
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      mask: 31
    SOLUTION
      mask: 0x1F
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      mask: 15
    SOLUTION
      mask: 0o17
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      separator: "a\tb"
    SOLUTION
      separator: "a	b"
    SAME
  end

  def test_ignores_template_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      line: ~"|count|:\n"
    SOLUTION
      line: ~"|count|:
      "
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate: 1.5
    SOLUTION
      rate: 1.50
    SAME
  end

  def test_keeps_character_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      letter: '\n'
    SOLUTION
      letter: 'n'
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter: 'a'
    SOLUTION
      letter: "a"
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rate: 1
    SOLUTION
      rate: 1.0
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting: "hello"
    SOLUTION
      greeting: "goodbye"
    DIFFERENT
  end

  def test_keeps_strings_over_several_lines_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pattern: {
          ab
      }
    SOLUTION
      pattern: "ab"
    DIFFERENT
  end

  def test_keeps_strings_with_colons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pattern: {:ab:}
    SOLUTION
      pattern: "ab"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      pattern: "a\d"
    SOLUTION
      pattern: "ad"
    DIFFERENT
  end
end
