require "test_helper"

class Arm64AssemblyRepresentationNamesTest < RosettaTest
  track "arm64-assembly"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      .equ LIMIT, 8
      count:
          mov x0, #LIMIT
          b done
      done:
          ret
    SOLUTION
      .equ MAXIMUM, 8
      total:
          mov x0, #MAXIMUM
          b finish
      finish:
          ret
    SAME
  end

  def test_keeps_labels_apart_by_case
    assert_names(
      <<~SOLUTION,
        loop:
            b LOOP
        LOOP:
            b loop
      SOLUTION
      placeholders: %w[loop LOOP],
      unchanged: %w[b]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        greet:
            bl printf
            ret
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[printf bl ret]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        .equ LIMIT, 8
        count:
            mov x0, #LIMIT
            ret
      SOLUTION
      placeholders: %w[LIMIT count],
      unchanged: %w[mov ret]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        .globl is_leap
        is_leap:
            cbz x0, done
            mov x0, #1
        done:
            ret
      SOLUTION
      placeholders: %w[is_leap done],
      unchanged: %w[cbz mov ret]
    )
  end

  def test_renames_labels_that_start_with_a_dot
    assert_names(
      <<~SOLUTION,
        count:
            b .loop
        .loop:
            ret
      SOLUTION
      placeholders: %w[count .loop],
      unchanged: %w[b ret]
    )
  end

  def test_renames_local_labels
    assert_names(
      <<~SOLUTION,
        count:
        1:
            sub x0, x0, #1
            cbnz x0, 1b
            ret
      SOLUTION
      placeholders: %w[count 1],
      unchanged: %w[sub cbnz]
    )
  end

  def test_renames_macros_and_parameters
    assert_names(
      <<~'SOLUTION',
        .macro push reg
            str \reg, [sp, #-16]!
        .endm
        count:
            push x0
            ret
      SOLUTION
      placeholders: %w[push reg count],
      unchanged: %w[str ret]
    )
  end

  def test_renames_register_aliases
    assert_names(
      <<~SOLUTION,
        total .req x0
        count:
            add total, total, #1
            ret
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[add ret]
    )
  end
end
