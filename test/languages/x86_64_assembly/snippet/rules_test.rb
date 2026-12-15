require "test_helper"

class X8664AssemblySnippetRulesTest < RosettaTest
  track "x86-64-assembly"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          add rax, 1

      ; the end

          ret
    SOLUTION
      count:
          add rax, 1

          ret
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          mov al, ';'
          ret
    SOLUTION
      count:
          mov al, ';'
          ret
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      message: db "a; b", 0
    SOLUTION
      message: db "a; b", 0
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count:
          add rax, 1  ; the next number
          ret
    SOLUTION
      count:
          add rax, 1
          ret
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ; Counts up
      count:
          add rax, 1
          ret
    SOLUTION
      count:
          add rax, 1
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
      ; Leap year check.
      ; rdi holds the year.
      section .text
      global leap

      leap:
          mov eax, edi        ; copy the year
          and eax, 3          ; divisible by 4?
          jnz .no

          ; century years need 400

          mov eax, 1
          ret
      .no:
          xor eax, eax
          ret

    SOLUTION
      section .text
      global leap

      leap:
          mov eax, edi
          and eax, 3
          jnz .no

          mov eax, 1
          ret
      .no:
          xor eax, eax
          ret
    SNIPPET
  end

  def test_keeps_comment_markers_in_data_and_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      section .data
          message db "Hello; world", 0   ; the greeting

      section .text
      global length

      length:
          xor rax, rax



          ; walk the bytes
      .next:
          cmp byte [rdi + rax], ';'
          je .done            ; stop at a semicolon
          inc rax
          jmp .next
      .done:
          ret
    SOLUTION
      section .data
          message db "Hello; world", 0

      section .text
      global length

      length:
          xor rax, rax

      .next:
          cmp byte [rdi + rax], ';'
          je .done
          inc rax
          jmp .next
      .done:
    SNIPPET
  end

  def test_removes_comments_in_macros_and_constants
    assert_snippet <<~SOLUTION, <<~SNIPPET
      %include "debug.mac"
      LIMIT equ 8   ; largest count

      %macro bump 1
          add %1, 1   ; one more
      %endmacro

      global count
      count:
          xor rax, rax

          ; loop until the limit
      .loop:
          bump rax
          cmp rax, LIMIT
          jl .loop
          ret
    SOLUTION
      %include "debug.mac"
      LIMIT equ 8

      %macro bump 1
          add %1, 1
      %endmacro

      global count
      count:
          xor rax, rax

      .loop:
          bump rax
          cmp rax, LIMIT
          jl .loop
    SNIPPET
  end
end
