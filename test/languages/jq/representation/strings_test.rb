require "test_helper"

class JqRepresentationStringsTest < RosettaTest
  track "jq"

  def test_ignores_quotes_around_an_object_key
    assert_same_representation <<~SOLUTION, <<~SAME
      {name: 1}
    SOLUTION
      {"name": 1}
    SAME
  end

  def test_ignores_spaces_in_string_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      "Hello, \(.name)!"
    SOLUTION
      "Hello, \( .name )!"
    SAME
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      "a"
    SOLUTION
      "A"
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      "Item #1"
    SOLUTION
      "Item "
    DIFFERENT
  end

  def test_keeps_escaped_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      "a\\b"
    SOLUTION
      "a\b"
    DIFFERENT
  end

  def test_keeps_escaped_quotes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      "a\"b"
    SOLUTION
      "ab"
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      "Hello, \(.name)!"
    SOLUTION
      "Hello, .name!"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      "a\tb"
    SOLUTION
      "a b"
    DIFFERENT
  end

  def test_reads_escaped_line_breaks
    assert_same_representation <<~'SOLUTION', <<~SAME
      "a\nb"
    SOLUTION
      "a
      b"
    SAME
  end
end
