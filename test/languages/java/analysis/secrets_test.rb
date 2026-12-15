require "test_helper"

class JavaSecretsAnalysisTest < RosettaTest
  track "java"
  exercise "secrets"

  def test_clears_bits_without_bitwise_not
    assert_comments ["java.secrets.prefer_bitwise_not (informative)"], <<~SOLUTION
      class Secrets {
          static int clearBits(int value, int mask) { return value & (mask ^ 0xFFFFFFFF); }
      }
    SOLUTION
  end

  def test_clears_bits_without_the_operator
    expected = [
      ["java.secrets.use_bitwise_operator (essential)", { operatorToUse: "&", calledMethod: "clearBits" }]
    ]
    assert_comments expected, <<~SOLUTION
      class Secrets {
          static int clearBits(int value, int mask) { return value - (value | mask) + mask; }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Secrets {
          static int shiftBack(int value, int amount) { return value >>> amount; }
          static int setBits(int value, int mask) { return value | mask; }
          static int flipBits(int value, int mask) { return value ^ mask; }
          static int clearBits(int value, int mask) { return value & ~mask; }
      }
    SOLUTION
  end

  def test_flips_bits_without_the_operator
    assert_comments [["java.secrets.use_bitwise_operator (essential)", { operatorToUse: "^", calledMethod: "flipBits" }]], <<~SOLUTION
      class Secrets {
          static int flipBits(int value, int mask) { return (value | mask) - (value & mask); }
      }
    SOLUTION
  end

  def test_sets_bits_without_the_operator
    assert_comments [["java.secrets.use_bitwise_operator (essential)", { operatorToUse: "|", calledMethod: "setBits" }]], <<~SOLUTION
      class Secrets {
          static int setBits(int value, int mask) { return value + mask; }
      }
    SOLUTION
  end

  def test_shifts_back_without_the_operator
    expected = [
      ["java.secrets.use_bitwise_operator (essential)", { operatorToUse: ">>>", calledMethod: "shiftBack" }]
    ]
    assert_comments expected, <<~SOLUTION
      class Secrets {
          static int shiftBack(int value, int amount) { return value / (1 << amount); }
      }
    SOLUTION
  end

  def test_uses_a_ternary
    assert_comments ["java.secrets.avoid_conditional_logic (actionable)"], <<~SOLUTION
      class Secrets {
          static int setBits(int value, int mask) { return mask == 0 ? value : value | mask; }
      }
    SOLUTION
  end

  def test_uses_if
    assert_comments ["java.secrets.avoid_conditional_logic (actionable)"], <<~SOLUTION
      class Secrets {
          static int setBits(int value, int mask) {
              if (mask == 0) {
                  return value;
              }
              return value | mask;
          }
      }
    SOLUTION
  end
end
