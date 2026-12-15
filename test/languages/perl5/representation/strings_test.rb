require "test_helper"

class Perl5RepresentationStringsTest < RosettaTest
  track "perl5"

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      my $text = 'it\'s';
    SOLUTION
      my $text = "it's";
    SAME
  end

  def test_ignores_heredoc_indentation
    assert_same_representation <<~SOLUTION, <<~'SAME'
      my $text = <<~END;
          Hello $name
          END
    SOLUTION
      my $text = "Hello $name\n";
    SAME
  end

  def test_ignores_heredocs
    assert_same_representation <<~SOLUTION, <<~'SAME'
      my $text = <<END;
      Hello
      END
    SOLUTION
      my $text = "Hello\n";
    SAME
  end

  def test_ignores_q_and_qq
    assert_same_representation <<~SOLUTION, <<~SAME
      my $greeting = q{Hello};
      my $other = qq{Hi};
    SOLUTION
      my $greeting = 'Hello';
      my $other = "Hi";
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      my $greeting = 'Hello';
    SOLUTION
      my $greeting = "Hello";
    SAME
  end

  def test_ignores_quoted_heredocs
    assert_same_representation <<~SOLUTION, <<~SAME
      my $text = <<'END';
      Hello $name
      END
    SOLUTION
      my $text = 'Hello $name
      ';
    SAME
  end

  def test_ignores_quotes_before_a_fat_comma
    assert_same_representation <<~SOLUTION, <<~SAME
      my %scores = (alice => 1);
    SOLUTION
      my %scores = ('alice', 1);
    SAME
  end

  def test_ignores_quotes_in_hash_subscripts
    assert_same_representation <<~SOLUTION, <<~SAME
      my $score = $scores{alice};
    SOLUTION
      my $score = $scores{'alice'};
    SAME
  end

  def test_ignores_word_lists_inside_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      my @letters = ('c', qw(a b));
    SOLUTION
      my @letters = ('c', 'a', 'b');
    SAME
  end

  def test_ignores_word_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      my @letters = qw(a b);
    SOLUTION
      my @letters = ('a', 'b');
    SAME
  end

  def test_keeps_escapes_in_single_quotes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      my $text = 'a\n';
    SOLUTION
      my $text = "a\n";
    DIFFERENT
  end

  def test_keeps_strings_with_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $text = "$name";
    SOLUTION
      my $text = $name;
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      my $text = "a\x41";
    SOLUTION
      my $text = "aA";
    DIFFERENT
  end

  def test_reads_escapes_in_double_quotes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      my $text = "a\tb\n\\";
    SOLUTION
      my $text = "a	b
      \\";
    SAME
  end
end
