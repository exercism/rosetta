require "test_helper"

class X8664AssemblyRepresentationRulesTest < RosettaTest
  track "x86-64-assembly"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      count: mov rax, [[rbx
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, (2 * 3) + 1
          ret
    SOLUTION
      count:
          mov rax, 2 * 3 + 1
          ret
    SAME
  end

  def test_ignores_case_of_directives
    assert_same_representation <<~SOLUTION, <<~SAME
      section .text
      global count
      count:
          ret
    SOLUTION
      SECTION .text
      GLOBAL count
      count:
          ret
    SAME
  end

  def test_ignores_case_of_instructions_and_registers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          mov rax, qword [rbx]
          ret
    SOLUTION
      count:
          MOV RAX, QWORD [RBX]
          RET
    SAME
  end

  def test_ignores_colons_after_constant_labels
    assert_same_representation <<~SOLUTION, <<~SAME
      LIMIT equ 8
    SOLUTION
      LIMIT: equ 8
    SAME
  end

  def test_ignores_colons_after_data_labels
    assert_same_representation <<~SOLUTION, <<~SAME
      section .data
      message db "hi", 0
    SOLUTION
      section .data
      message: db "hi", 0
    SAME
  end

  def test_ignores_labels_before_data_on_their_own_line
    assert_same_representation <<~SOLUTION, <<~SAME
      section .data
      message db "hi", 0
    SOLUTION
      section .data
      message:
          db "hi", 0
    SAME
  end

  def test_ignores_labels_on_their_own_line
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          jmp count
    SOLUTION
      count: jmp count
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add rax, 1
          ret
    SOLUTION
      count:   add   rax,1

               ret
    SAME
  end

  def test_ignores_segment_and_section
    assert_same_representation <<~SOLUTION, <<~SAME
      section .data
      message db "hi", 0
    SOLUTION
      segment .data
      message db "hi", 0
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          pop rax
          ret
    SOLUTION
      count:
          pop rax,
          ret
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          mov rax, (1 + 2) * 3
          ret
    SOLUTION
      count:
          mov rax, 1 + 2 * 3
          ret
    DIFFERENT
  end

  def test_keeps_data_without_a_label_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      db "hi", 0
    SOLUTION
      message db "hi", 0
    DIFFERENT
  end

  def test_keeps_registers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          add rax, 1
          ret
    SOLUTION
      count:
          add rbx, 1
          ret
    DIFFERENT
  end

  def test_keeps_sections_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      section .data
      message db "hi", 0
    SOLUTION
      section .rodata
      message db "hi", 0
    DIFFERENT
  end
end
