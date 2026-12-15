require "test_helper"

class TclRepresentationEscapesTest < RosettaTest
  track "tcl"

  def test_ignores_escaped_backslashes_in_patterns
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      regexp {\d} $text
    SOLUTION
      regexp "\\d" $text
    SAME
  end

  def test_ignores_escaped_punctuation
    assert_same_representation <<~'SOLUTION', <<~SAME
      puts "\-"
    SOLUTION
      puts -
    SAME
  end

  def test_ignores_escaped_spaces
    assert_same_representation <<~'SOLUTION', <<~SAME
      puts a\ b
    SOLUTION
      puts "a b"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      puts "a\tb"
    SOLUTION
      puts "a	b"
    SAME
  end

  def test_keeps_escaped_letters_apart_from_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      puts "\d"
    SOLUTION
      puts "\\d"
    DIFFERENT
  end

  def test_keeps_escapes_in_patterns_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      regexp \d $text
    SOLUTION
      regexp {\d} $text
    DIFFERENT
  end

  def test_keeps_unicode_escapes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts "é"
    SOLUTION
      puts "è"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      puts "\x41"
    SOLUTION
      puts A
    DIFFERENT
  end
end
