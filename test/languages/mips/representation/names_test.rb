require "test_helper"

class MipsRepresentationNamesTest < RosettaTest
  track "mips"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      .eqv LIMIT 8
      count:
          li $v0, LIMIT
          b done
      done:
          jr $ra
    SOLUTION
      .eqv MAXIMUM 8
      total:
          li $v0, MAXIMUM
          b finish
      finish:
          jr $ra
    SAME
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        greet:
            jal print_string
            jr $ra
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[print_string jal jr]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        .eqv LIMIT 8
        count:
            li $v0, LIMIT
            jr $ra
      SOLUTION
      placeholders: %w[LIMIT count],
      unchanged: %w[li jr]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        count:
            beqz $a0, done
            li $v0, 1
        done:
            jr $ra
      SOLUTION
      placeholders: %w[count done],
      unchanged: %w[beqz li jr]
    )
  end

  def test_renames_macros_and_parameters
    assert_names(
      <<~SOLUTION,
        .macro store (%value)
            sw %value, 0($sp)
        .end_macro
        count:
            store ($t0)
            jr $ra
      SOLUTION
      placeholders: %w[store %value count],
      unchanged: %w[sw jr]
    )
  end
end
