require "test_helper"

class MipsRepresentationTextTest < RosettaTest
  track "mips"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Counts up
      count:
          addi $v0, $v0, 1  # the next number
          jr $ra
    SOLUTION
      count:
          addi $v0, $v0, 1
          jr $ra
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      message: .asciiz "a\tb"
    SOLUTION
      message: .asciiz "a	b"
    SAME
  end

  def test_keeps_newline_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      message: .asciiz "hello\n"
    SOLUTION
      message: .asciiz "hello"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      message: .asciiz "hello"
    SOLUTION
      message: .asciiz "world"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      message: .asciiz "a\x41"
    SOLUTION
      message: .asciiz "aA"
    DIFFERENT
  end
end
