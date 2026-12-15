require "test_helper"

class MoonscriptRepresentationStringsTest < RosettaTest
  track "moonscript"

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'it\'s'
    SOLUTION
      text = "it's"
    SAME
  end

  def test_ignores_escaped_whitespace
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text = 'a\nb'
    SOLUTION
      text = "a\nb"
    SAME
  end

  def test_ignores_long_strings_with_equals_signs
    assert_same_representation <<~SOLUTION, <<~SAME
      name = [==[you]==]
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_long_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      name = [[you]]
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      name = 'you'
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_the_line_break_after_a_long_string_opens
    assert_same_representation <<~SOLUTION, <<~SAME
      name = [[
      you]]
    SOLUTION
      name = [[you]]
    SAME
  end

  def test_keeps_escapes_in_long_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = [[a\n]]
    SOLUTION
      text = 'a\n'
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "hello #{name}"
    SOLUTION
      text = 'hello #{name}'
    DIFFERENT
  end

  def test_keeps_string_keys_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      point = {"row": 1}
    SOLUTION
      point = {row: 1}
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = 'a\qb'
    SOLUTION
      text = 'aqb'
    DIFFERENT
  end
end
