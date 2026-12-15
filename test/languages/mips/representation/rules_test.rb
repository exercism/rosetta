require "test_helper"

class MipsRepresentationRulesTest < RosettaTest
  track "mips"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      count: li $v0, ((
    SOLUTION
  end

  def test_ignores_commas_between_operands
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          addi $v0, $v0, 1
          jr $ra
    SOLUTION
      count:
          addi $v0 $v0 1
          jr $ra
    SAME
  end

  def test_ignores_empty_brackets_after_macro_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      .macro clear
          move $t0, $zero
      .end_macro
      count:
          clear
          jr $ra
    SOLUTION
      .macro clear
          move $t0, $zero
      .end_macro
      count:
          clear()
          jr $ra
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          addi $v0, $v0, 1
          jr $ra
    SOLUTION
      count:
         addi   $v0,$v0,1

         jr   $ra
    SAME
  end

  def test_ignores_space_before_macro_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      .macro store (%value)
          sw %value, 0($sp)
      .end_macro
      count:
          store($t0)
          jr $ra
    SOLUTION
      .macro store (%value)
          sw %value, 0($sp)
      .end_macro
      count:
          store ($t0)
          jr $ra
    SAME
  end

  def test_ignores_spaces_before_label_colons
    assert_same_representation <<~SOLUTION, <<~SAME
      count:
          jr $ra
    SOLUTION
      count :
          jr $ra
    SAME
  end

  def test_keeps_instructions_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          addi $t0, $t0, 1
          jr $ra
    SOLUTION
      count:
          subi $t0, $t0, 1
          jr $ra
    DIFFERENT
  end

  def test_keeps_macro_calls_apart_from_instructions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .macro clear
          move $t0, $zero
      .end_macro
      count:
          clear
          jr $ra
    SOLUTION
      count:
          move $t0, $zero
          jr $ra
    DIFFERENT
  end

  def test_keeps_registers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count:
          addi $t0, $t0, 1
          jr $ra
    SOLUTION
      count:
          addi $t1, $t1, 1
          jr $ra
    DIFFERENT
  end
end
