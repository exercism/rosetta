require "test_helper"

class JavaAnnalynsInfiltrationAnalysisTest < RosettaTest
  track "java"
  exercise "annalyns-infiltration"

  def test_allows_brackets_around_an_or_inside_an_and
    assert_comments [], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canSpy(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake) {
              return knightIsAwake && (archerIsAwake || prisonerIsAwake);
          }
      }
    SOLUTION
  end

  def test_brackets_an_and_after_an_or
    assert_comments ["java.annalyns-infiltration.some_parentheses_are_redundant (informative)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canSpy(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake) {
              return knightIsAwake || (archerIsAwake && prisonerIsAwake);
          }
      }
    SOLUTION
  end

  def test_brackets_an_and_before_an_or
    assert_comments ["java.annalyns-infiltration.some_parentheses_are_redundant (informative)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canSpy(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake) {
              return (archerIsAwake && prisonerIsAwake) || knightIsAwake;
          }
      }
    SOLUTION
  end

  def test_compares_with_false
    assert_comments ["java.annalyns-infiltration.avoid_comparison_with_literal (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return knightIsAwake == false;
          }
      }
    SOLUTION
  end

  def test_compares_with_not_equal
    assert_comments ["java.annalyns-infiltration.avoid_comparison_with_literal (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return knightIsAwake != true;
          }
      }
    SOLUTION
  end

  def test_compares_with_true_on_the_left
    assert_comments ["java.annalyns-infiltration.avoid_comparison_with_literal (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return true == knightIsAwake;
          }
      }
    SOLUTION
  end

  def test_compares_with_true
    assert_comments ["java.annalyns-infiltration.avoid_comparison_with_literal (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return knightIsAwake == true;
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return !knightIsAwake;
          }

          static boolean canFreePrisoner(boolean knightIsAwake, boolean archerIsAwake, boolean prisonerIsAwake, boolean petDogIsPresent) {
              return petDogIsPresent && !archerIsAwake || prisonerIsAwake && !knightIsAwake && !archerIsAwake;
          }
      }
    SOLUTION
  end

  def test_returns_false
    assert_comments ["java.annalyns-infiltration.avoid_boolean_literal_returns (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return false;
          }
      }
    SOLUTION
  end

  def test_returns_true
    assert_comments ["java.annalyns-infiltration.avoid_boolean_literal_returns (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              return true;
          }
      }
    SOLUTION
  end

  def test_uses_if
    assert_comments ["java.annalyns-infiltration.avoid_if_statements (essential)"], <<~SOLUTION
      class AnnalynsInfiltration {
          static boolean canFastAttack(boolean knightIsAwake) {
              if (knightIsAwake) {
                  return !knightIsAwake;
              }
              return !knightIsAwake;
          }
      }
    SOLUTION
  end
end
