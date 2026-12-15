require "test_helper"

class MipsSnippetRulesTest < RosettaTest
  track "mips"

  def test_collapses_blank_lines_around_removed_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .eqv LIMIT 8

      .globl count

      count:
          jr $ra
    SOLUTION
      .eqv LIMIT 8

      count:
          jr $ra
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          li $t0, '#'
          jr $ra
    SOLUTION
      count:
          li $t0, '#'
          jr $ra
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      message: .asciiz "# not a comment"
    SOLUTION
      message: .asciiz "# not a comment"
    SNIPPET
  end

  def test_keeps_other_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .eqv LIMIT 8
      count:
          li $v0, LIMIT
          jr $ra
    SOLUTION
      .eqv LIMIT 8
      count:
          li $v0, LIMIT
          jr $ra
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          addi $v0, $v0, 1  # the next number
          jr $ra
    SOLUTION
      count:
          addi $v0, $v0, 1
          jr $ra
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Counts up
      count:
          addi $v0, $v0, 1
          jr $ra
    SOLUTION
      count:
          addi $v0, $v0, 1
          jr $ra
    SNIPPET
  end

  def test_removes_data_directive
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .data
      message: .asciiz "hi"
    SOLUTION
      message: .asciiz "hi"
    SNIPPET
  end

  def test_removes_directives_in_the_middle
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .data
      message: .asciiz "hi"

      .text
      count:
          jr $ra
    SOLUTION
      message: .asciiz "hi"

      count:
          jr $ra
    SNIPPET
  end

  def test_removes_globl_directive
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .globl count
      count:
          jr $ra
    SOLUTION
      count:
          jr $ra
    SNIPPET
  end

  def test_removes_text_directive
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .text
      count:
          jr $ra
    SOLUTION
      count:
          jr $ra
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET

      count:
          jr $ra

    SOLUTION
      count:
          jr $ra
    SNIPPET
  end

  def test_combines_comments_directives_blank_lines_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Leap year check.
      # $a0 holds the year.
              .text
              .globl leap

      leap:
              andi $t0, $a0, 3      # divisible by 4?
              bnez $t0, no

              # century years need 400

              li $v0, 1
              jr $ra
      no:
              li $v0, 0
              jr $ra

    SOLUTION
      leap:
              andi $t0, $a0, 3
              bnez $t0, no

              li $v0, 1
              jr $ra
      no:
              li $v0, 0
              jr $ra
    SNIPPET
  end

  def test_keeps_comment_markers_in_data_and_removes_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
              .data
      msg:    .asciiz "# not a comment"   # the greeting
      sep:    .byte '#'

              .text
              .globl length

      length:
              move $v0, $zero



              # walk the bytes
      loop:
              lb $t0, 0($a0)
              beqz $t0, done      # stop at zero
              addi $v0, $v0, 1
              addi $a0, $a0, 1
              j loop
      done:
              jr $ra
    SOLUTION
      msg:    .asciiz "# not a comment"
      sep:    .byte '#'

      length:
              move $v0, $zero

      loop:
              lb $t0, 0($a0)
              beqz $t0, done
              addi $v0, $v0, 1
              addi $a0, $a0, 1
              j loop
      done:
              jr $ra
    SNIPPET
  end

  def test_removes_comments_in_macros_and_constants
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .eqv LIMIT 8   # largest count

      .macro bump (%reg)
          addi %reg, %reg, 1   # one more
      .end_macro

      .text
      .globl count
      count:
          move $v0, $zero

          # loop until the limit
      loop:
          bump ($v0)
          blt $v0, LIMIT, loop
          jr $ra
    SOLUTION
      .eqv LIMIT 8

      .macro bump (%reg)
          addi %reg, %reg, 1
      .end_macro

      count:
          move $v0, $zero

      loop:
          bump ($v0)
          blt $v0, LIMIT, loop
          jr $ra
    SNIPPET
  end
end
