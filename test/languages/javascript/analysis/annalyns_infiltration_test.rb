require "test_helper"

class JavaScriptAnnalynsInfiltrationAnalysisTest < RosettaTest
  track "javascript"
  exercise "annalyns-infiltration"

  def test_allows_an_if_in_can_free_prisoner
    assert_comments [], <<~SOLUTION
      export function canFreePrisoner(knightIsAwake, archerIsAwake, prisonerIsAwake, petDogIsPresent) {
        if (petDogIsPresent) return !archerIsAwake;
        return prisonerIsAwake && !knightIsAwake && !archerIsAwake;
      }
    SOLUTION
  end

  def test_casts_to_boolean
    assert_comments ["javascript.annalyns-infiltration.must_not_explicitly_cast (essential)"], <<~SOLUTION
      export const canSpy = (knightIsAwake, archerIsAwake, prisonerIsAwake) =>
        Boolean(knightIsAwake || archerIsAwake || prisonerIsAwake);
    SOLUTION
  end

  def test_compares_with_false
    assert_comments ["javascript.annalyns-infiltration.must_not_use_literals (essential)"], <<~SOLUTION
      export const canExecuteFastAttack = (knightIsAwake) => knightIsAwake === false;
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const canExecuteFastAttack = (knightIsAwake) => !knightIsAwake;

      export const canSpy = (knightIsAwake, archerIsAwake, prisonerIsAwake) =>
        knightIsAwake || archerIsAwake || prisonerIsAwake;
    SOLUTION
  end

  def test_returns_true_from_an_if
    assert_comments ["javascript.annalyns-infiltration.must_not_use_literals (essential)"], <<~SOLUTION
      export function canSignalPrisoner(archerIsAwake, prisonerIsAwake) {
        if (archerIsAwake) {
          return true;
        }
        return prisonerIsAwake;
      }
    SOLUTION
  end

  def test_stops_at_the_first_essential_comment
    assert_comments ["javascript.annalyns-infiltration.must_not_use_literals (essential)"], <<~SOLUTION
      export const canExecuteFastAttack = (knightIsAwake) => Boolean(knightIsAwake === false);
    SOLUTION
  end

  def test_uses_an_if
    assert_comments ["javascript.annalyns-infiltration.can_simplify_conditionals (actionable)"], <<~SOLUTION
      export function canSignalPrisoner(archerIsAwake, prisonerIsAwake) {
        if (archerIsAwake) return !archerIsAwake;
        return prisonerIsAwake;
      }
    SOLUTION
  end
end
