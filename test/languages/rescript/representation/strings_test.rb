require "test_helper"

class RescriptRepresentationStringsTest < RosettaTest
  track "rescript"

  def test_ignores_escaped_newlines
    assert_same_representation <<~'SOLUTION', <<~SAME
      let lines = "a\nb"
    SOLUTION
      let lines = "a
      b"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let columns = "a\tb"
    SOLUTION
      let columns = "a	b"
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let letter = 'a'
    SOLUTION
      let letter = "a"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = "hello"
    SOLUTION
      let greeting = "goodbye"
    DIFFERENT
  end

  def test_keeps_template_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = "hello"
    SOLUTION
      let greeting = `hello`
    DIFFERENT
  end

  def test_keeps_the_text_of_template_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = `hello ${name}`
    SOLUTION
      let greeting = `goodbye ${name}`
    DIFFERENT
  end

  def test_keeps_unicode_escapes_apart_from_escaped_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      let letter = "\u0041"
    SOLUTION
      let letter = "\\u0041"
    DIFFERENT
  end

  def test_keeps_unicode_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let letter = "\u0041"
    SOLUTION
      let letter = "A"
    DIFFERENT
  end
end
