require "test_helper"

class OCamlRepresentationStringsTest < RosettaTest
  track "ocaml"

  def test_ignores_escaped_newlines
    assert_same_representation <<~'SOLUTION', <<~SAME
      let lines = "a\nb"
    SOLUTION
      let lines = "a
      b"
    SAME
  end

  def test_ignores_line_continuations_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      let greeting = "hello \
                      world"
    SOLUTION
      let greeting = "hello world"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~'SAME'
      let quote = {|say "hi"|}
    SOLUTION
      let quote = "say \"hi\""
    SAME
  end

  def test_ignores_the_id_of_a_quoted_string
    assert_same_representation <<~SOLUTION, <<~'SAME'
      let quote = {text|say "hi"|text}
    SOLUTION
      let quote = "say \"hi\""
    SAME
  end

  def test_keeps_characters_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let show = print 'a'
    SOLUTION
      let show = print a
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let letter = 'a'
    SOLUTION
      let letter = "a"
    DIFFERENT
  end

  def test_keeps_numeric_escapes_apart_from_escaped_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      let letter = "\065"
    SOLUTION
      let letter = "\\065"
    DIFFERENT
  end

  def test_keeps_numeric_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let letter = "\065"
    SOLUTION
      let letter = "A"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = "hello"
    SOLUTION
      let greeting = "goodbye"
    DIFFERENT
  end
end
