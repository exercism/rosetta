require "test_helper"

class Arm64AssemblySnippetRulesTest < RosettaTest
  track "arm64-assembly"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          add x0, x0, #1

      // the end

          ret
    SOLUTION
      count:
          add x0, x0, #1

          ret
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      message:
          .asciz "// not a comment"
    SOLUTION
      message:
          .asciz "// not a comment"
    SNIPPET
  end

  def test_keeps_immediates
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Counts up */
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          add x0, x0, #1  // the next number
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SNIPPET
  end

  def test_removes_hash_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Counts up
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SNIPPET
  end

  def test_removes_slash_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Counts up
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      count:
          ret

    SOLUTION
      count:
          ret
    SNIPPET
  end

  def test_combines_comments_blank_lines_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET

      /* Leap year check.
         x0 holds the year. */
      .text
      .globl leap_year   // exported for the tests

      leap_year:
          mov    x9, #4         // years divisible by 4
          udiv   x1, x0, x9
          msub   x1, x1, x9, x0
          cbnz   x1, no_leap

          # century years need 400
          mov    x9, #100
          udiv   x1, x0, x9
          msub   x1, x1, x9, x0
          cbnz   x1, leap

          mov    x0, #0
          ret

    SOLUTION
      .text
      .globl leap_year

      leap_year:
          mov    x9, #4
          udiv   x1, x0, x9
          msub   x1, x1, x9, x0
          cbnz   x1, no_leap

          mov    x9, #100
          udiv   x1, x0, x9
          msub   x1, x1, x9, x0
          cbnz   x1, leap

          mov    x0, #0
    SNIPPET
  end

  def test_keeps_string_markers_and_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Counts the bytes of a string.
      .data
      message:
          .asciz "// not a comment"   // kept in the string

      .text
      .globl length

      length:
          mov x1, x0



          # step through the bytes
      1:  ldrb w2, [x1], #1
          cbnz w2, 1b   /* until zero */

          sub x0, x1, x0
          ret
    SOLUTION
      .data
      message:
          .asciz "// not a comment"

      .text
      .globl length

      length:
          mov x1, x0

      1:  ldrb w2, [x1], #1
          cbnz w2, 1b

          sub x0, x1, x0
          ret
    SNIPPET
  end

  def test_removes_comments_in_macros_and_constants
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      .equ LIMIT, 8   // largest count

      .macro bump reg
          add \reg, \reg, #1   // one more
      .endm

      .globl count
      count:
          mov x1, #0

          /* loop until the limit */
      loop:
          bump x1
          cmp x1, #LIMIT
          b.lt loop
          mov x0, x1
          ret
    SOLUTION
      .equ LIMIT, 8

      .macro bump reg
          add \reg, \reg, #1
      .endm

      .globl count
      count:
          mov x1, #0

      loop:
          bump x1
          cmp x1, #LIMIT
          b.lt loop
          mov x0, x1
    SNIPPET
  end
end
