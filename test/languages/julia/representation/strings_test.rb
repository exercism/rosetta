require "test_helper"

class JuliaRepresentationStringsTest < RosettaTest
  track "julia"

  def test_ignores_brackets_around_interpolated_names
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = "Hello, $(name)"
    SOLUTION
      greeting = "Hello, $name"
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      greeting = "\u00e9\tz"
    SOLUTION
      greeting = "é	z"
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = """Hello"""
    SOLUTION
      greeting = "Hello"
    SAME
  end

  def test_keeps_brackets_around_interpolated_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "Hello, $(person.name)"
    SOLUTION
      greeting = "Hello, $person.name"
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter = 'a'
    SOLUTION
      letter = "a"
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter = 'a'
    SOLUTION
      letter = 'b'
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      tag = "#one"
    SOLUTION
      tag = "one"
    DIFFERENT
  end

  def test_keeps_docstrings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      "Doubles a number."
      double(number) = number * 2
    SOLUTION
      "Doubles."
      double(number) = number * 2
    DIFFERENT
  end

  def test_keeps_escaped_dollars_apart_from_interpolations
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      greeting = "\$name"
    SOLUTION
      greeting = "$name"
    DIFFERENT
  end

  def test_keeps_raw_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pattern = raw"a"
    SOLUTION
      pattern = "a"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "Hello"
    SOLUTION
      greeting = "Hi"
    DIFFERENT
  end

  def test_keeps_the_indentation_of_triple_quoted_lines
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = """
          Hello
          """
    SOLUTION
      greeting = "Hello"
    DIFFERENT
  end

  def test_reads_character_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      letter = '\u41'
    SOLUTION
      letter = 'A'
    SAME
  end
end
