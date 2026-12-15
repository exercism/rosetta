require "test_helper"

class EighthRepresentationTextTest < RosettaTest
  track "8th"

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      : label "a\tb" ;
    SOLUTION
      : label "a	b" ;
    SAME
  end

  def test_keeps_spaces_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : label "a b" ;
    SOLUTION
      : label "ab" ;
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      : label "a\x41" ;
    SOLUTION
      : label "aA" ;
    DIFFERENT
  end

  def test_reads_line_break_escapes_in_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      : label "a\nb" ;
    SOLUTION
      : label "a
      b" ;
    SAME
  end

  def test_treats_bare_map_keys_as_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      : person { age: 36 } ;
    SOLUTION
      : person { "age": 36 } ;
    SAME
  end
end
