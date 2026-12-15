require "test_helper"

class ErlangRepresentationStringsTest < RosettaTest
  track "erlang"

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text() -> "it\'s".
    SOLUTION
      text() -> "it's".
    SAME
  end

  def test_ignores_newline_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      text() -> "one\ntwo".
    SOLUTION
      text() -> "one
      two".
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      status() -> 'ok'.
    SOLUTION
      status() -> ok.
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      greeting() -> "hello\sworld".
    SOLUTION
      greeting() -> "hello world".
    SAME
  end

  def test_joins_neighbouring_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting() -> "hello " "world".
    SOLUTION
      greeting() -> "hello world".
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter() -> "a".
    SOLUTION
      letter() -> $a.
    DIFFERENT
  end

  def test_keeps_strings_apart_from_atoms
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting() -> "hello".
    SOLUTION
      greeting() -> hello.
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting() -> "hello".
    SOLUTION
      greeting() -> "goodbye".
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      letter() -> "\101".
    SOLUTION
      letter() -> "\\101".
    DIFFERENT
  end
end
