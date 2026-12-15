require "test_helper"

class PrologRepresentationStringsTest < RosettaTest
  track "prolog"

  def test_ignores_character_codes
    assert_same_representation <<~SOLUTION, <<~SAME
      letter(0'a).
    SOLUTION
      letter(97).
    SAME
  end

  def test_ignores_doubled_quotes_in_strings
    assert_same_representation <<~SOLUTION, <<~'SAME'
      greeting("say ""hi""").
    SOLUTION
      greeting("say \"hi\"").
    SAME
  end

  def test_ignores_escaped_character_codes
    assert_same_representation <<~'SOLUTION', <<~SAME
      newline(0'\n).
    SOLUTION
      newline(10).
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text("it\'s").
    SOLUTION
      text("it's").
    SAME
  end

  def test_ignores_quote_character_codes
    assert_same_representation <<~SOLUTION, <<~SAME
      quote(0''').
    SOLUTION
      quote(39).
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      status('ok').
    SOLUTION
      status(ok).
    SAME
  end

  def test_ignores_space_character_codes
    assert_same_representation <<~SOLUTION, <<~SAME
      space(0' ).
    SOLUTION
      space(32).
    SAME
  end

  def test_keeps_character_codes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter(0'a).
    SOLUTION
      letter(0'b).
    DIFFERENT
  end

  def test_keeps_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      greeting("a\tb").
    SOLUTION
      greeting("a\nb").
    DIFFERENT
  end

  def test_keeps_quoted_empty_lists_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      status('[]').
    SOLUTION
      status([]).
    DIFFERENT
  end

  def test_keeps_strings_apart_from_atoms
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting("hello").
    SOLUTION
      greeting(hello).
    DIFFERENT
  end

  def test_keeps_strings_apart_from_code_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting("hello").
    SOLUTION
      greeting(`hello`).
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting("hello").
    SOLUTION
      greeting("goodbye").
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      letter("\x41\").
    SOLUTION
      letter("\\x41\\").
    DIFFERENT
  end
end
