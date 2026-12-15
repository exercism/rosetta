require "test_helper"

class IdrisRepresentationStringsTest < RosettaTest
  track "idris"

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      name : String
      name = "a\tb"
    SOLUTION
      name : String
      name = "a	b"
    SAME
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter : Char
      letter = 'a'
    SOLUTION
      letter : Char
      letter = "a"
    DIFFERENT
  end

  def test_keeps_interpolations_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      greeting : String -> String
      greeting name = "One for \{name}"
    SOLUTION
      greeting : String -> String
      greeting name = "One for \{greeting}"
    DIFFERENT
  end

  def test_keeps_multi_line_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text : String
      text = """
        one
        """
    SOLUTION
      text : String
      text = """
        two
        """
    DIFFERENT
  end

  def test_keeps_pattern_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count : String -> Int
      count "a" = 1
      count _ = 0
    SOLUTION
      count : String -> Int
      count "b" = 1
      count _ = 0
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      name : String
      name = "you"
    SOLUTION
      name : String
      name = "me"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      name : String
      name = "\x41"
    SOLUTION
      name : String
      name = "A"
    DIFFERENT
  end
end
