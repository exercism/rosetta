require "test_helper"

class VlangRepresentationLiteralsTest < RosettaTest
  track "vlang"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count := 0b11
    SOLUTION
      count := 3
    SAME
  end

  def test_ignores_braces_around_interpolated_names
    assert_same_representation <<~SOLUTION, <<~SAME
      message := 'Hello, $name!'
    SOLUTION
      message := 'Hello, ${name}!'
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      count := 1_000
    SOLUTION
      count := 1000
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      message := 'it\'s'
    SOLUTION
      message := "it's"
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter := '\x41'
    SOLUTION
      letter := 'A'
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      ratio := 1e3
    SOLUTION
      ratio := 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count := 0x1F
    SOLUTION
      count := 31
    SAME
  end

  def test_ignores_octal_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter := '\101'
    SOLUTION
      letter := 'A'
    SAME
  end

  def test_ignores_octal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      count := 0o17
    SOLUTION
      count := 15
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      count := 017
    SOLUTION
      count := 15
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting := "Hello"
    SOLUTION
      greeting := 'Hello'
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      path := r'a\n'
    SOLUTION
      path := 'a\\n'
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      ratio := 1.50
    SOLUTION
      ratio := 1.5
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter := '\u0041'
    SOLUTION
      letter := 'A'
    SAME
  end

  def test_keeps_c_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting := c'Hello'
    SOLUTION
      greeting := 'Hello'
    DIFFERENT
  end

  def test_keeps_dollars_before_field_access
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      message := 'Hello, $person.name'
    SOLUTION
      message := 'Hello, ${person.name}'
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ratio := 1.0
    SOLUTION
      ratio := 1
    DIFFERENT
  end

  def test_keeps_format_specifiers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      message := '${ratio:5.2f}'
    SOLUTION
      message := '${ratio:5.3f}'
    DIFFERENT
  end

  def test_keeps_high_byte_escapes_apart_from_characters
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      letter := '\xFF'
    SOLUTION
      letter := 'ÿ'
    DIFFERENT
  end

  def test_keeps_runes_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter := `a`
    SOLUTION
      letter := 'a'
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      message := 'a\qb'
    SOLUTION
      message := 'aqb'
    DIFFERENT
  end
end
