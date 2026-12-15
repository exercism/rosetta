require "test_helper"

class JavaScriptLasagnaAnalysisTest < RosettaTest
  track "javascript"
  exercise "lasagna"

  def test_allows_other_numbers_in_the_layer_time
    assert_comments [], <<~SOLUTION
      export function preparationTimeInMinutes(numberOfLayers) {
        return numberOfLayers + numberOfLayers;
      }
    SOLUTION
  end

  def test_declares_the_oven_time_with_let
    expected = [
      ["javascript.general.prefer_const_over_let_and_var (informative)", { kind: "let", name: "EXPECTED_MINUTES_IN_OVEN" }]
    ]
    assert_comments expected, <<~SOLUTION
      export let EXPECTED_MINUTES_IN_OVEN = 40;
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const EXPECTED_MINUTES_IN_OVEN = 40;
      const PREPARATION_MINUTES_PER_LAYER = 2;

      export function remainingMinutesInOven(actualMinutesInOven) {
        return EXPECTED_MINUTES_IN_OVEN - actualMinutesInOven;
      }

      export function preparationTimeInMinutes(numberOfLayers) {
        return numberOfLayers * PREPARATION_MINUTES_PER_LAYER;
      }

      export function totalTimeInMinutes(numberOfLayers, actualMinutesInOven) {
        return preparationTimeInMinutes(numberOfLayers) + actualMinutesInOven;
      }
    SOLUTION
  end

  def test_repeats_the_preparation_time
    expected = [
      [
        "javascript.lasagna.must_call_preparation_time_in_minutes (essential)",
        { target: "totalTimeInMinutes", function: "preparationTimeInMinutes" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      const PREPARATION_MINUTES_PER_LAYER = 2;

      export function totalTimeInMinutes(numberOfLayers, actualMinutesInOven) {
        return numberOfLayers * PREPARATION_MINUTES_PER_LAYER + actualMinutesInOven;
      }
    SOLUTION
  end

  def test_writes_the_layer_time_as_a_number
    expected = [
      [
        "javascript.general.replace_magic_with_identifier (actionable)",
        { literal: "2", identifier: "PREPARATION_MINUTES_PER_LAYER" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export function preparationTimeInMinutes(numberOfLayers) {
        return numberOfLayers * 2;
      }
    SOLUTION
  end

  def test_writes_the_oven_time_as_a_number
    expected = [
      ["javascript.general.replace_magic_with_identifier (actionable)", { literal: "40", identifier: "EXPECTED_MINUTES_IN_OVEN" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function remainingMinutesInOven(actualMinutesInOven) {
        return 40 - actualMinutesInOven;
      }
    SOLUTION
  end
end
