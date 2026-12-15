require "test_helper"

class TclRepresentationQuotesTest < RosettaTest
  track "tcl"

  def test_ignores_quotes_around_a_word_with_a_substitution
    assert_same_representation <<~SOLUTION, <<~'SAME'
      puts "Hello, $name"
    SOLUTION
      puts Hello,\ $name
    SAME
  end

  def test_ignores_quotes_around_joined_parts
    assert_same_representation <<~SOLUTION, <<~SAME
      puts "a$name"
    SOLUTION
      puts a$name
    SAME
  end

  def test_ignores_quotes_around_substitutions
    assert_same_representation <<~SOLUTION, <<~SAME
      puts "$name"
    SOLUTION
      puts $name
    SAME
  end

  def test_ignores_quotes_around_words
    assert_same_representation <<~SOLUTION, <<~SAME
      puts "abc"
    SOLUTION
      puts abc
    SAME
  end

  def test_keeps_joined_parts_apart_from_separate_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts a$name
    SOLUTION
      puts a $name
    DIFFERENT
  end

  def test_keeps_joined_variables_apart_from_separate_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts $first$second
    SOLUTION
      puts $first $second
    DIFFERENT
  end

  def test_keeps_spaces_in_quotes_apart_from_separate_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts "a $name"
    SOLUTION
      puts a $name
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      return "you"
    SOLUTION
      return "me"
    DIFFERENT
  end
end
