require "test_helper"

class RRepresentationStringsTest < RosettaTest
  track "r"

  def test_ignores_case_of_raw_string_prefixes
    assert_same_representation <<~SOLUTION, <<~SAME
      pattern <- R"[a]"
    SOLUTION
      pattern <- "a"
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      greeting <- 'it\'s'
    SOLUTION
      greeting <- "it's"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting <- 'Hello'
    SOLUTION
      greeting <- "Hello"
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      greeting <- "Hello\tworld\n"
    SOLUTION
      greeting <- 'Hello\tworld\n'
    SAME
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      tag <- "#one"
    SOLUTION
      tag <- "one"
    DIFFERENT
  end

  def test_keeps_quoted_values_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      person <- list("name")
    SOLUTION
      person <- list(name)
    DIFFERENT
  end

  def test_keeps_raw_strings_apart_from_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      pattern <- r"(a\n)"
    SOLUTION
      pattern <- "a\n"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting <- "Hello"
    SOLUTION
      greeting <- "Hi"
    DIFFERENT
  end

  def test_keeps_unicode_escapes_as_written
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      letter <- "\u00e9"
    SOLUTION
      letter <- "é"
    DIFFERENT
  end

  def test_treats_argument_names_in_quotes_as_names
    assert_same_representation <<~SOLUTION, <<~SAME
      person <- list("name" = "Ann")
    SOLUTION
      person <- list(name = "Ann")
    SAME
  end

  def test_treats_raw_strings_as_strings_with_escapes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      pattern <- r"(a\n)"
    SOLUTION
      pattern <- "a\\n"
    SAME
  end
end
