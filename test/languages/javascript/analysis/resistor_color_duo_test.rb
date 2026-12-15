require "test_helper"

class JavaScriptResistorColorDuoAnalysisTest < RosettaTest
  track "javascript"
  exercise "resistor-color-duo"

  def test_allows_joining_mapped_digits
    assert_comments [], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = (colors) => Number(colors.slice(0, 2).map(colorCode).join(''));
    SOLUTION
  end

  def test_declares_a_list_in_the_function
    expected = [
      [
        "javascript.resistor-color-duo.prefer_extracted_top_level_constant (actionable)",
        { name: "CODES", value: "...", "method.signature": "function decodedValue([tens, ones]) ..." }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export function decodedValue([tens, ones]) {
        const CODES = ['black', 'brown', 'red'];
        return CODES.indexOf(tens) * 10 + CODES.indexOf(ones);
      }
    SOLUTION
  end

  def test_declares_an_object_in_the_function
    expected = [
      [
        "javascript.resistor-color-duo.prefer_extracted_top_level_constant (actionable)",
        { name: "CODES", value: "...", "method.signature": "function decodedValue([tens, ones]) ..." }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export function decodedValue([tens, ones]) {
        const CODES = { black: 0, brown: 1, red: 2 };
        return CODES[tens] * 10 + CODES[ones];
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = ([tens, ones]) => colorCode(tens) * 10 + colorCode(ones);
    SOLUTION
  end

  def test_exports_in_a_list
    expected = [
      [
        "javascript.resistor-color-duo.export_inline (informative)",
        { "method.signature": "const decodedValue = ([tens, ones]) => ..." }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      const decodedValue = ([tens, ones]) => colorCode(tens) * 10 + colorCode(ones);

      export { decodedValue };
    SOLUTION
  end

  def test_indexes_into_the_parameter
    assert_comments [["javascript.resistor-color-duo.destructuring_in_parameter (informative)", { parameter: "colors" }]], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = (colors) => colorCode(colors[0]) * 10 + colorCode(colors[1]);
    SOLUTION
  end

  def test_joins_digits_in_a_template
    assert_comments ["javascript.resistor-color-duo.use_math_instead_of_type_juggling (actionable)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = ([tens, ones]) => Number(`${colorCode(tens)}${colorCode(ones)}`);
    SOLUTION
  end

  def test_loops_with_for_each
    expected = [
      ["javascript.resistor-color-duo.use_array_comprehensions (actionable)", { current: ".forEach(...)" }]
    ]
    assert_comments expected, <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export function decodedValue(colors) {
        let value = 0;
        colors.slice(0, 2).forEach((color) => {
          value = value * 10 + colorCode(color);
        });
        return value;
      }
    SOLUTION
  end

  def test_loops_with_for_of
    expected = [
      ["javascript.resistor-color-duo.use_array_comprehensions (actionable)", { current: "for(...) { }" }]
    ]
    assert_comments expected, <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export function decodedValue(colors) {
        let value = 0;
        for (const color of colors.slice(0, 2)) value = value * 10 + colorCode(color);
        return value;
      }
    SOLUTION
  end

  def test_takes_an_extra_parameter
    assert_comments ["javascript.resistor-color-duo.signature_not_optimal (essential)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = ([tens, ones], base = 10) => colorCode(tens) * base + colorCode(ones);
    SOLUTION
  end

  def test_uses_number_parse_int
    assert_comments ["javascript.resistor-color-duo.prefer_number_over_parse (actionable)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = (colors) => Number.parseInt(colors.slice(0, 2).map(colorCode).join(''));
    SOLUTION
  end

  def test_uses_parse_int
    assert_comments ["javascript.resistor-color-duo.prefer_number_over_parse (actionable)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];
      const colorCode = (color) => COLORS.indexOf(color);

      export const decodedValue = (colors) => parseInt(colors.slice(0, 2).map(colorCode).join(''));
    SOLUTION
  end
end
