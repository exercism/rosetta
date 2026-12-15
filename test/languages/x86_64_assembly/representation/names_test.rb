require "test_helper"

class X8664AssemblyRepresentationNamesTest < RosettaTest
  track "x86-64-assembly"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT equ 8
      count:
          mov rax, LIMIT
          jmp done
      done:
          ret
    SOLUTION
      MAXIMUM equ 8
      total:
          mov rax, MAXIMUM
          jmp finish
      finish:
          ret
    SAME
  end

  def test_keeps_labels_apart_by_case
    assert_names(
      <<~SOLUTION,
        loop:
            jmp LOOP
        LOOP:
            jmp loop
      SOLUTION
      placeholders: %w[loop LOOP],
      unchanged: %w[jmp]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        extern printf
        greet:
            call printf
            ret
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[printf call ret]
    )
  end

  def test_renames_assigns
    assert_names(
      <<~SOLUTION,
        %assign step 1
        count:
            add rax, step
            ret
      SOLUTION
      placeholders: %w[step count],
      unchanged: %w[add ret]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        LIMIT equ 8
        count:
            mov rax, LIMIT
            ret
      SOLUTION
      placeholders: %w[LIMIT count],
      unchanged: %w[mov ret]
    )
  end

  def test_renames_data
    assert_names(
      <<~SOLUTION,
        section .data
        message db "hi", 0
        section .text
        greet:
            lea rax, [message]
            ret
      SOLUTION
      placeholders: %w[message greet],
      unchanged: %w[lea ret]
    )
  end

  def test_renames_defines
    assert_names(
      <<~SOLUTION,
        %define LIMIT 8
        count:
            mov rax, LIMIT
            ret
      SOLUTION
      placeholders: %w[LIMIT count],
      unchanged: %w[mov ret]
    )
  end

  def test_renames_defines_with_parameters
    assert_names(
      <<~SOLUTION,
        %define bigger(left, right) left
        count:
            mov rax, bigger(1, 2)
            ret
      SOLUTION
      placeholders: %w[bigger left right count],
      unchanged: %w[mov ret]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        global is_leap
        is_leap:
            test edi, 3
            jz done
        done:
            ret
      SOLUTION
      placeholders: %w[is_leap done],
      unchanged: %w[test jz ret]
    )
  end

  def test_renames_local_labels
    assert_names(
      <<~SOLUTION,
        count:
            jmp .loop
        .loop:
            ret
      SOLUTION
      placeholders: %w[count .loop],
      unchanged: %w[jmp ret]
    )
  end

  def test_renames_macro_labels
    assert_names(
      <<~SOLUTION,
        %macro check 0
            jz %%skip
        %%skip:
        %endmacro
      SOLUTION
      placeholders: ["check", "%%skip"],
      unchanged: %w[jz]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        %macro twice 1
            add %1, %1
        %endmacro
        count:
            twice rax
            ret
      SOLUTION
      placeholders: %w[twice count],
      unchanged: %w[add ret]
    )
  end

  def test_renames_strucs_and_fields
    assert_names(
      <<~SOLUTION,
        struc point
            .x resq 1
        endstruc
      SOLUTION
      placeholders: %w[point .x],
      unchanged: %w[resq]
    )
  end
end
