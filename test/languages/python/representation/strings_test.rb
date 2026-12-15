require "test_helper"

class PythonRepresentationStringsTest < RosettaTest
  track "python"

  def test_ignores_adjacent_bytes
    assert_same_representation <<~SOLUTION, <<~SAME
      data = b"a" b"b"
    SOLUTION
      data = b"ab"
    SAME
  end

  def test_ignores_adjacent_f_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      text = f"{count} " "items"
    SOLUTION
      text = f"{count} items"
    SAME
  end

  def test_ignores_case_of_the_bytes_prefix
    assert_same_representation <<~SOLUTION, <<~SAME
      data = B"a"
    SOLUTION
      data = b"a"
    SAME
  end

  def test_ignores_case_of_the_f_prefix
    assert_same_representation <<~SOLUTION, <<~SAME
      text = F"{count}"
    SOLUTION
      text = f"{count}"
    SAME
  end

  def test_ignores_doubled_braces_in_f_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      text = f"{{a}}"
    SOLUTION
      text = f"{{" "a}"
    SAME
  end

  def test_ignores_escaped_backslashes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text = "a\\b"
    SOLUTION
      text = r"a\b"
    SAME
  end

  def test_ignores_escaped_double_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'say \"hi\"'
    SOLUTION
      text = 'say "hi"'
    SAME
  end

  def test_ignores_escaped_line_breaks_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "one\
      two"
    SOLUTION
      text = "onetwo"
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'it\'s'
    SOLUTION
      text = "it's"
    SAME
  end

  def test_ignores_escapes_of_control_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "\a\b\f\v"
    SOLUTION
      text = ""
    SAME
  end

  def test_ignores_quote_style_of_f_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      text = f'a {count}'
    SOLUTION
      text = f"a {count}"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = 'hello'
    SOLUTION
      greeting = "hello"
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      pattern = r"a\n"
    SOLUTION
      pattern = "a\\n"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "a\tb"
    SOLUTION
      text = "a	b"
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      text = """one
      two"""
    SOLUTION
      text = "one\ntwo"
    SAME
  end

  def test_joins_neighbouring_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      text = "one" "two"
    SOLUTION
      text = "onetwo"
    SAME
  end

  def test_keeps_carriage_returns_apart_from_line_breaks
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "a\rb"
    SOLUTION
      text = "a\nb"
    DIFFERENT
  end

  def test_keeps_f_string_conversions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = f"{count!r}"
    SOLUTION
      text = f"{count}"
    DIFFERENT
  end

  def test_keeps_f_string_formats
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = f"{count:>10}"
    SOLUTION
      text = f"{count:<10}"
    DIFFERENT
  end

  def test_keeps_newlines_apart_from_backslash_n
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "a\n"
    SOLUTION
      text = "a\\n"
    DIFFERENT
  end

  def test_keeps_strings_apart_from_bytes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "a"
    SOLUTION
      text = b"a"
    DIFFERENT
  end

  def test_keeps_strings_apart_from_f_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "a"
    SOLUTION
      text = f"a"
    DIFFERENT
  end

  def test_keeps_strings_apart_from_u_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "a"
    SOLUTION
      text = u"a"
    DIFFERENT
  end

  def test_keeps_template_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "a"
    SOLUTION
      text = t"a"
    DIFFERENT
  end

  def test_keeps_text_beside_f_string_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = f"a {count}"
    SOLUTION
      text = f"a{count}"
    DIFFERENT
  end
end
