require "test_helper"

class ElmRepresentationStringsTest < RosettaTest
  track "elm"

  def test_ignores_escaped_backslashes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      path =
          "\u{5C}"
    SOLUTION
      path =
          "\\"
    SAME
  end

  def test_ignores_escaped_single_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      quote =
          "\'"
    SOLUTION
      quote =
          "'"
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      greeting =
          "H\u{65}llo"
    SOLUTION
      greeting =
          "Hello"
    SAME
  end

  def test_ignores_escapes_of_special_characters
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      line =
          "\u{A}"
    SOLUTION
      line =
          "\n"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting =
          """Hello"""
    SOLUTION
      greeting =
          "Hello"
    SAME
  end

  def test_keeps_escapes_that_are_not_characters
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      greeting =
          "a\u{D800}"
    SOLUTION
      greeting =
          "a"
    DIFFERENT
  end
end
