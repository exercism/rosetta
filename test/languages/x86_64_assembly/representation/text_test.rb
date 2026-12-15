require "test_helper"

class X8664AssemblyRepresentationTextTest < RosettaTest
  track "x86-64-assembly"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ; Counts up
      count:
          add rax, 1  ; the next number
          ret
    SOLUTION
      count:
          add rax, 1
          ret
    SAME
  end

  def test_ignores_quote_style_of_backquotes
    assert_same_representation <<~SOLUTION, <<~SAME
      message db 'hi', 0
    SOLUTION
      message db `hi`, 0
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      message db "hi", 0
    SOLUTION
      message db 'hi', 0
    SAME
  end

  def test_keeps_backquote_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      message db `hi\n`, 0
    SOLUTION
      message db 'hi\n', 0
    DIFFERENT
  end

  def test_keeps_spaces_in_quoted_preprocessor_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      %error "a  b"
    SOLUTION
      %error "a b"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      message db "hi", 0
    SOLUTION
      message db "ho", 0
    DIFFERENT
  end
end
