require "test_helper"

class SMLRepresentationStringsTest < RosettaTest
  track "sml"

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      val text = "a\tb\n"
    SOLUTION
      val text = "a	b
      "
    SAME
  end

  def test_ignores_string_gaps
    assert_same_representation <<~'SOLUTION', <<~SAME
      val text = "ab\
         \cd"
    SOLUTION
      val text = "abcd"
    SAME
  end

  def test_keeps_characters_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val letter = shout #"a"
    SOLUTION
      val letter = shout a
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val letter = #"a"
    SOLUTION
      val letter = "a"
    DIFFERENT
  end

  def test_keeps_numeric_escapes_apart_from_escaped_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      val text = "\065"
    SOLUTION
      val text = "\\065"
    DIFFERENT
  end

  def test_keeps_numeric_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      val text = "\065"
    SOLUTION
      val text = "A"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val text = "hello"
    SOLUTION
      val text = "world"
    DIFFERENT
  end
end
