require "test_helper"

class PureScriptRepresentationStringsTest < RosettaTest
  track "purescript"

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      name = """you"""
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      name = "say \"hi\""
    SOLUTION
      name = """say "hi""""
    SAME
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter = 'a'
    SOLUTION
      letter = "a"
    DIFFERENT
  end

  def test_keeps_escapes_in_triple_quoted_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      name = """a\n"""
    SOLUTION
      name = "a\n"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      name = "\x41"
    SOLUTION
      name = "\\x41"
    DIFFERENT
  end
end
