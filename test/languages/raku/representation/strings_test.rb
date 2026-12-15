require "test_helper"

class RakuRepresentationStringsTest < RosettaTest
  track "raku"

  def test_ignores_curly_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      say ‘hello’;
    SOLUTION
      say 'hello';
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      say 'it\'s';
    SOLUTION
      say "it's";
    SAME
  end

  def test_ignores_escaped_sigils
    assert_same_representation <<~'SOLUTION', <<~SAME
      say "cost\$5";
    SOLUTION
      say 'cost$5';
    SAME
  end

  def test_ignores_heredoc_indentation
    assert_same_representation <<~SOLUTION, <<~SAME
      my $text = q:to/END/;
              hello
                world
              END
    SOLUTION
      my $text = q:to/END/;
          hello
            world
          END
    SAME
  end

  def test_ignores_newline_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      say "one\ntwo";
    SOLUTION
      say "one
      two";
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      say 'hello';
    SOLUTION
      say "hello";
    SAME
  end

  def test_keeps_heredoc_lines_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $text = q:to/END/;
          hello
            world
          END
    SOLUTION
      my $text = q:to/END/;
          hello
          world
          END
    DIFFERENT
  end

  def test_keeps_single_quoted_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      say 'one\ntwo';
    SOLUTION
      say "one\ntwo";
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      say 'hello';
    SOLUTION
      say 'goodbye';
    DIFFERENT
  end

  def test_keeps_strings_with_interpolation_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      say "hello $name";
    SOLUTION
      say 'hello $name';
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      say "\x41";
    SOLUTION
      say 'A';
    DIFFERENT
  end
end
