require "test_helper"

class FSharpRepresentationStringsTest < RosettaTest
  track "fsharp"

  def test_ignores_quote_style
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      let plain = "a\"b"
      let verbatim = @"a""b"
      let triple = """a"b"""
    SOLUTION
      let plain = "a\"b"
      let verbatim = "a\"b"
      let triple = "a\"b"
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let letter = "\x41\u0042"
    SOLUTION
      let letter = "AB"
    SAME
  end

  def test_keeps_backslashes_in_verbatim_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      let text = @"a\nb"
    SOLUTION
      let text = "a\nb"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let text = "a\qb"
    SOLUTION
      let text = "aqb"
    DIFFERENT
  end
end
