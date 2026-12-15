require "test_helper"

class Arm64AssemblyRepresentationRulesTest < RosettaTest
  track "arm64-assembly"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      count: mov x0, [[x1
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add x0, x0, #(1 << 4)
          ret
    SOLUTION
      count:
          add x0, x0, #1 << 4
          ret
    SAME
  end

  def test_ignores_case_of_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      pick:
          csel x0, x1, x2, eq
          ret
    SOLUTION
      pick:
          csel x0, x1, x2, EQ
          ret
    SAME
  end

  def test_ignores_case_of_instructions_and_registers
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add x0, x0, x1, lsl #2
          ret
    SOLUTION
      count:
          ADD X0, X0, X1, LSL #2
          RET
    SAME
  end

  def test_ignores_equ_and_set
    assert_same_representation <<~SOLUTION, <<~SAME
      .equ LIMIT, 8
      count:
          mov x0, #LIMIT
          ret
    SOLUTION
      .set LIMIT, 8
      count:
          mov x0, #LIMIT
          ret
    SAME
  end

  def test_ignores_equals_sign_in_constants
    assert_same_representation <<~SOLUTION, <<~SAME
      .equ LIMIT, 8
      count:
          mov x0, #LIMIT
          ret
    SOLUTION
      LIMIT = 8
      count:
          mov x0, #LIMIT
          ret
    SAME
  end

  def test_ignores_global_and_globl
    assert_same_representation <<~SOLUTION, <<~SAME
      .globl count
      count:
          ret
    SOLUTION
      .global count
      count:
          ret
    SAME
  end

  def test_ignores_hash_before_immediates
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, 1
          ret
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:   add   x0,x0,#1

               ret
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1; ret
    SAME
  end

  def test_keeps_eqv_apart_from_equ
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .equ LIMIT, 8
      count:
          mov x0, #LIMIT
          ret
    SOLUTION
      .eqv LIMIT, 8
      count:
          mov x0, #LIMIT
          ret
    DIFFERENT
  end

  def test_keeps_instructions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          sub x0, x0, #1
          ret
    DIFFERENT
  end

  def test_keeps_literal_loads_apart_from_immediates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          mov x0, #1
          ret
    SOLUTION
      count:
          ldr x0, =1
          ret
    DIFFERENT
  end

  def test_keeps_local_label_directions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
      1:
          cbz x0, 1b
          ret
    SOLUTION
      count:
      1:
          cbz x0, 1f
          ret
    DIFFERENT
  end

  def test_keeps_macro_calls_apart_from_instructions
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      .macro load reg
          ldr \reg, [x0]
      .endm
      count:
          load x1
          ret
    SOLUTION
      count:
          ldr x1, [x0]
          ret
    DIFFERENT
  end

  def test_keeps_register_aliases_apart_from_registers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total .req x0
      count:
          add total, total, #1
          ret
    SOLUTION
      count:
          add x0, x0, #1
          ret
    DIFFERENT
  end

  def test_keeps_registers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          add x0, x0, #1
          ret
    SOLUTION
      count:
          add x1, x1, #1
          ret
    DIFFERENT
  end
end
