require "test_helper"

class HaskellRepresentationStringsTest < RosettaTest
  track "haskell"

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      greeting = "a\tb"
    SOLUTION
      greeting = "a	b"
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter = 'a'
    SOLUTION
      letter = "a"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "hello"
    SOLUTION
      greeting = "goodbye"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      letter = "\65"
    SOLUTION
      letter = "\\65"
    DIFFERENT
  end

  def test_keeps_unread_escapes_apart_from_split_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      letter = "\65"
    SOLUTION
      letter = "\6\&5"
    DIFFERENT
  end
end
