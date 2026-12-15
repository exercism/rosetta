require "test_helper"

class UnisonRepresentationStringsTest < RosettaTest
  track "unison"

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      name : Text
      name = "a\tb"
    SOLUTION
      name : Text
      name = "a	b"
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter : Char
      letter = ?a
    SOLUTION
      letter : Text
      letter = "a"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      name : Text
      name = "you"
    SOLUTION
      name : Text
      name = "me"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      name : Text
      name = "\x41"
    SOLUTION
      name : Text
      name = "\\x41"
    DIFFERENT
  end
end
