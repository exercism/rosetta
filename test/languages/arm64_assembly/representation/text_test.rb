require "test_helper"

class Arm64AssemblyRepresentationTextTest < RosettaTest
  track "arm64-assembly"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Counts up
      count:
          add x0, x0, #1  // the next number
          /* the end */
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SAME
  end

  def test_drops_hash_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Counts up
      count:
          ret
    SOLUTION
      count:
          ret
    SAME
  end

  def test_ignores_closing_quote_of_characters
    assert_same_representation <<~SOLUTION, <<~SAME
      letter:
          mov w0, #'a'
          ret
    SOLUTION
      letter:
          mov w0, #'a
          ret
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      message:
          .asciz "a\tb"
    SOLUTION
      message:
          .asciz "a	b"
    SAME
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter:
          mov w0, #'a'
          ret
    SOLUTION
      letter:
          mov w0, #'b'
          ret
    DIFFERENT
  end

  def test_keeps_newline_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      message:
          .asciz "hello\n"
    SOLUTION
      message:
          .asciz "hello"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      message:
          .asciz "hello"
    SOLUTION
      message:
          .asciz "world"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      message:
          .asciz "a\x41"
    SOLUTION
      message:
          .asciz "aA"
    DIFFERENT
  end
end
