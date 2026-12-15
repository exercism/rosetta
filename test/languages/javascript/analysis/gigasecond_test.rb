require "test_helper"

class JavaScriptGigasecondAnalysisTest < RosettaTest
  track "javascript"
  exercise "gigasecond"

  def test_allows_let_inside_the_function
    assert_comments [], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export function gigasecond(date) {
        let time = date.getTime();
        return new Date(time + GIGASECOND_IN_MS);
      }
    SOLUTION
  end

  def test_allows_powers_multiplied
    assert_comments [], <<~SOLUTION
      const GIGASECOND_IN_MS = 1e9 * 1e3;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_allows_set_time_on_a_copy
    assert_comments [], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export function gigasecond(date) {
        const later = new Date(date.getTime());
        later.setTime(later.getTime() + GIGASECOND_IN_MS);
        return later;
      }
    SOLUTION
  end

  def test_declares_the_constant_in_the_function
    expected = [
      ["javascript.gigasecond.prefer_extracted_top_level_constant (actionable)", { name: "GIGASECOND_IN_MS", value: "10 ** 12" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function gigasecond(date) {
        const GIGASECOND_IN_MS = 10 ** 12;
        return new Date(date.getTime() + GIGASECOND_IN_MS);
      }
    SOLUTION
  end

  def test_declares_the_constant_with_let
    expected = [
      ["javascript.general.prefer_const_over_let_and_var (informative)", { kind: "let", name: "GIGASECOND_IN_MS" }]
    ]
    assert_comments expected, <<~SOLUTION
      let GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_declares_the_constant_with_var
    expected = [
      ["javascript.general.prefer_const_over_let_and_var (informative)", { kind: "var", name: "GIGASECOND_IN_MS" }]
    ]
    assert_comments expected, <<~SOLUTION
      var GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_exports_a_function_in_a_list
    expected = [
      ["javascript.gigasecond.export_inline (informative)", { "method.signature": "function gigasecond(date) ..." }]
    ]
    assert_comments expected, <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      function gigasecond(date) {
        return new Date(date.getTime() + GIGASECOND_IN_MS);
      }

      export { gigasecond };
    SOLUTION
  end

  def test_exports_an_arrow_function_in_a_list
    expected = [
      ["javascript.gigasecond.export_inline (informative)", { "method.signature": "const gigasecond = (date) => ..." }]
    ]
    assert_comments expected, <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);

      export { gigasecond };
    SOLUTION
  end

  def test_gets_seconds_of_the_date
    assert_comments ["javascript.gigasecond.dont_use_get_seconds (essential)"], <<~SOLUTION
      export function gigasecond(date) {
        const later = new Date(date);
        later.setSeconds(date.getSeconds() + 1e9);
        return later;
      }
    SOLUTION
  end

  def test_sets_seconds_on_the_date
    assert_comments ["javascript.gigasecond.prefer_side_effect_free_date (actionable)"], <<~SOLUTION
      export function gigasecond(date) {
        date.setSeconds(1e9);
        return date;
      }
    SOLUTION
  end

  def test_takes_an_extra_parameter
    assert_comments ["javascript.gigasecond.signature_not_optimal (actionable)"], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date, seconds = 1) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_uses_date_parse
    assert_comments [["javascript.gigasecond.dont_use_date_parse (essential)", { "parameter.name": "date" }]], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date) => new Date(Date.parse(date) + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_uses_value_of
    assert_comments ["javascript.gigasecond.dont_use_date_value (essential)"], <<~SOLUTION
      const GIGASECOND_IN_MS = 10 ** 12;

      export const gigasecond = (date) => new Date(date.valueOf() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_writes_1e12_in_the_function
    expected = [
      ["javascript.gigasecond.prefer_top_level_constant (actionable)", { name: "GIGASECOND_IN_MS", value: "1e12" }]
    ]
    assert_comments expected, <<~SOLUTION
      export const gigasecond = (date) => new Date(date.getTime() + 1e12);
    SOLUTION
  end

  def test_writes_a_billion_times_a_thousand
    expected = [
      ["javascript.gigasecond.prefer_number_comprehension (actionable)", { literal: "1000000000 * 1000" }]
    ]
    assert_comments expected, <<~SOLUTION
      const GIGASECOND_IN_MS = 1000000000 * 1000;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_writes_a_power_in_the_function
    expected = [
      ["javascript.gigasecond.prefer_top_level_constant (actionable)", { name: "GIGASECOND_IN_MS", value: "10 ** 12" }]
    ]
    assert_comments expected, <<~SOLUTION
      export const gigasecond = (date) => new Date(date.getTime() + 10 ** 12);
    SOLUTION
  end

  def test_writes_a_product_in_the_function
    expected = [
      ["javascript.gigasecond.prefer_top_level_constant (actionable)", { name: "GIGASECOND_IN_MS", value: "(10 ** 9) * 1000" }]
    ]
    assert_comments expected, <<~SOLUTION
      export const gigasecond = (date) => new Date(date.getTime() + (10 ** 9) * 1000);
    SOLUTION
  end

  def test_writes_a_thousand_times_a_billion
    expected = [
      ["javascript.gigasecond.prefer_number_comprehension (actionable)", { literal: "1000 * 1000000000" }]
    ]
    assert_comments expected, <<~SOLUTION
      const GIGASECOND_IN_MS = 1000 * 1000000000;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_writes_math_pow_in_the_function
    expected = [
      ["javascript.gigasecond.prefer_top_level_constant (actionable)", { name: "GIGASECOND_IN_MS", value: "Math.pow(10, 12)" }]
    ]
    assert_comments expected, <<~SOLUTION
      export const gigasecond = (date) => new Date(date.getTime() + Math.pow(10, 12));
    SOLUTION
  end

  def test_writes_the_number_in_full
    assert_comments [["javascript.gigasecond.prefer_number_comprehension (actionable)", { literal: "1000000000000" }]], <<~SOLUTION
      const GIGASECOND_IN_MS = 1000000000000;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end

  def test_writes_three_thousands
    expected = [
      ["javascript.gigasecond.prefer_number_comprehension (actionable)", { literal: "1000 * 1000 * 1000" }]
    ]
    assert_comments expected, <<~SOLUTION
      const GIGASECOND_IN_MS = 1000 * 1000 * 1000;

      export const gigasecond = (date) => new Date(date.getTime() + GIGASECOND_IN_MS);
    SOLUTION
  end
end
