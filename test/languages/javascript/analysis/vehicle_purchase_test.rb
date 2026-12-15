require "test_helper"

class JavaScriptVehiclePurchaseAnalysisTest < RosettaTest
  track "javascript"
  exercise "vehicle-purchase"

  def test_allows_a_ternary_with_the_text_once
    assert_comments [], <<~SOLUTION
      export function chooseVehicle(option1, option2) {
        return (option1 < option2 ? option1 : option2) + ' is clearly the better choice.';
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export function needsLicense(kind) {
        return kind === 'car' || kind === 'truck';
      }

      export function chooseVehicle(option1, option2) {
        const choice = option1 < option2 ? option1 : option2;
        return `${choice} is clearly the better choice.`;
      }

      export function calculateResellPrice(originalPrice, age) {
        if (age < 3) {
          return originalPrice * 0.8;
        } else if (age > 10) {
          return originalPrice * 0.5;
        } else {
          return originalPrice * 0.7;
        }
      }
    SOLUTION
  end

  def test_returns_early_when_choosing
    assert_comments [["javascript.vehicle-purchase.use_if_else (informative)", { function: "chooseVehicle" }]], <<~SOLUTION
      export function chooseVehicle(option1, option2) {
        let choice = option2;
        if (option1 < option2) {
          choice = option1;
        }
        return `${choice} is clearly the better choice.`;
      }
    SOLUTION
  end

  def test_returns_early_when_pricing
    assert_comments [["javascript.vehicle-purchase.use_if_else (informative)", { function: "calculateResellPrice" }]], <<~SOLUTION
      export function calculateResellPrice(originalPrice, age) {
        if (age < 3) {
          return originalPrice * 0.8;
        }
        if (age > 10) {
          return originalPrice * 0.5;
        }
        return originalPrice * 0.7;
      }
    SOLUTION
  end

  def test_uses_an_if_to_check_for_a_license
    assert_comments ["javascript.vehicle-purchase.unnecessary_if_statement (actionable)"], <<~SOLUTION
      export function needsLicense(kind) {
        if (kind === 'car' || kind === 'truck') {
          return true;
        }
        return false;
      }
    SOLUTION
  end

  def test_writes_the_text_twice
    assert_comments ["javascript.vehicle-purchase.avoid_duplicate_literal_usage (informative)"], <<~SOLUTION
      export function chooseVehicle(option1, option2) {
        return option1 < option2
          ? `${option1} is clearly the better choice.`
          : option2 + ' is clearly the better choice.';
      }
    SOLUTION
  end
end
