require "test_helper"

class BashRepresentationStringsTest < RosettaTest
  track "bash"

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      echo 'Hello, world'
    SOLUTION
      echo "Hello, world"
    SAME
  end

  def test_ignores_quotes_around_an_empty_string
    assert_same_representation <<~SOLUTION, <<~SAME
      name=''
    SOLUTION
      name=""
    SAME
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "Item #1"
    SOLUTION
      echo "Item "
    DIFFERENT
  end

  def test_keeps_escapes_that_it_does_not_read_in_dollar_quotes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      echo $'A\x41'
    SOLUTION
      echo "AA"
    DIFFERENT
  end

  def test_keeps_expansions_in_quotes_apart_from_single_quotes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "$name"
    SOLUTION
      echo '$name'
    DIFFERENT
  end

  def test_keeps_other_backslashes_in_double_quotes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      echo "a\b"
    SOLUTION
      echo "ab"
    DIFFERENT
  end

  def test_keeps_quoted_expansions_apart_from_bare_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "$name"
    SOLUTION
      echo $name
    DIFFERENT
  end

  def test_keeps_quoted_words_apart_from_bare_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      echo "hello"
    SOLUTION
      echo hello
    DIFFERENT
  end

  def test_reads_a_backslash_at_the_end_of_a_line
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo "Hello, \
      world"
    SOLUTION
      echo "Hello, world"
    SAME
  end

  def test_reads_backslashes_in_dollar_quotes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      echo $'a\\b'
    SOLUTION
      echo 'a\b'
    SAME
  end

  def test_reads_double_quotes_in_dollar_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo $'say \"hi\"'
    SOLUTION
      echo 'say "hi"'
    SAME
  end

  def test_reads_escaped_dollars
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo "\$HOME"
    SOLUTION
      echo '$HOME'
    SAME
  end

  def test_reads_escaped_double_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo "Say \"hi\""
    SOLUTION
      echo 'Say "hi"'
    SAME
  end

  def test_reads_escapes_in_dollar_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo $'Hello,\tworld'
    SOLUTION
      echo "Hello,	world"
    SAME
  end

  def test_reads_single_quotes_in_dollar_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      echo $'it\'s'
    SOLUTION
      echo "it's"
    SAME
  end
end
