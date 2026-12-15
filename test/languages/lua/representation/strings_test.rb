require "test_helper"

class LuaRepresentationStringsTest < RosettaTest
  track "lua"

  def test_ignores_a_line_break_at_the_start_of_a_long_string
    assert_same_representation <<~SOLUTION, <<~SAME
      local name = [[you]]
    SOLUTION
      local name = [[
      you]]
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      local text = "it's"
    SOLUTION
      local text = "it\'s"
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      local text = "a\tb"
    SOLUTION
      local text = "a	b"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      local name = "you"
    SOLUTION
      local name = 'you'
    SAME
  end

  def test_keeps_long_strings_apart_from_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      local text = [[a\n]]
    SOLUTION
      local text = 'a\n'
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      local name = "you"
    SOLUTION
      local name = "me"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      local letter = "\65"
    SOLUTION
      local letter = "A"
    DIFFERENT
  end

  def test_reads_no_escapes_in_long_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      local text = [[a\n]]
    SOLUTION
      local text = 'a\\n'
    SAME
  end
end
