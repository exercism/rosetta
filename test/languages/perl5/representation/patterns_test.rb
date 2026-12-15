require "test_helper"

class Perl5RepresentationPatternsTest < RosettaTest
  track "perl5"

  def test_ignores_m_before_a_pattern
    assert_same_representation <<~SOLUTION, <<~SAME
      my $found = $text =~ m/a+/;
    SOLUTION
      my $found = $text =~ /a+/;
    SAME
  end

  def test_ignores_the_delimiters_of_a_pattern
    assert_same_representation <<~SOLUTION, <<~SAME
      my $found = $text =~ m{a+};
    SOLUTION
      my $found = $text =~ /a+/;
    SAME
  end

  def test_ignores_the_order_of_flags_in_substitutions
    assert_same_representation <<~SOLUTION, <<~SAME
      $text =~ s/a/b/gi;
    SOLUTION
      $text =~ s/a/b/ig;
    SAME
  end

  def test_ignores_the_order_of_flags
    assert_same_representation <<~SOLUTION, <<~SAME
      my $found = $text =~ /a+/ix;
    SOLUTION
      my $found = $text =~ /a+/xi;
    SAME
  end

  def test_ignores_y_and_tr
    assert_same_representation <<~SOLUTION, <<~SAME
      $text =~ y/a-z/A-Z/;
    SOLUTION
      $text =~ tr/a-z/A-Z/;
    SAME
  end

  def test_keeps_patterns_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $found = $text =~ /a/;
    SOLUTION
      my $found = $text =~ 'a';
    DIFFERENT
  end

  def test_keeps_patterns_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      my $found = $text =~ /a+/;
    SOLUTION
      my $found = $text =~ /a*/;
    DIFFERENT
  end

  def test_keeps_transliterations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $text =~ tr/a-z//;
    SOLUTION
      $text =~ tr/a{z//;
    DIFFERENT
  end
end
