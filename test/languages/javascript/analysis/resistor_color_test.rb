require "test_helper"

class JavaScriptResistorColorAnalysisTest < RosettaTest
  track "javascript"
  exercise "resistor-color"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color) => COLORS.indexOf(color);
    SOLUTION
  end

  def test_exports_the_colors_in_a_list
    expected = [
      [
        "javascript.resistor-color.export_inline (informative)",
        { "method.signature": "const colorCode = (color) => ...", "constant.signature": "const COLORS = ['black', 'brown', 'red'];" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color) => COLORS.indexOf(color);

      export { COLORS };
    SOLUTION
  end

  def test_exports_the_function_in_a_list
    expected = [
      [
        "javascript.resistor-color.export_inline (informative)",
        { "method.signature": "const colorCode = (color) => ...", "constant.signature": "const COLORS = ['black', 'brown', 'red'];" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      const colorCode = (color) => COLORS.indexOf(color);

      export { colorCode };
    SOLUTION
  end

  def test_loops_with_for_each
    assert_comments [["javascript.resistor-color.use_array_comprehensions (essential)", { current: ".forEach(...)" }]], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export function colorCode(color) {
        let code;
        COLORS.forEach((item, index) => {
          if (item === color) code = index;
        });
        return code;
      }
    SOLUTION
  end

  def test_loops_with_for_of
    assert_comments [["javascript.resistor-color.use_array_comprehensions (essential)", { current: "for(...) { }" }]], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export function colorCode(color) {
        let code = 0;
        for (const item of COLORS) {
          if (item === color) return code;
          code++;
        }
      }
    SOLUTION
  end

  def test_loops_with_for
    assert_comments [["javascript.resistor-color.use_array_comprehensions (essential)", { current: "for(...) { }" }]], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export function colorCode(color) {
        for (let i = 0; i < COLORS.length; i++) {
          if (COLORS[i] === color) return i;
        }
      }
    SOLUTION
  end

  def test_lower_cases_the_color
    assert_comments ["javascript.resistor-color.dont_normalise_inputs (actionable)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color) => COLORS.indexOf(color.toLowerCase());
    SOLUTION
  end

  def test_takes_an_extra_parameter
    assert_comments ["javascript.resistor-color.signature_not_optimal (essential)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color, colors = COLORS) => colors.indexOf(color);
    SOLUTION
  end

  def test_uses_find_index
    assert_comments [["javascript.resistor-color.use_index_of (essential)", { current: ".findIndex(...)" }]], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color) => COLORS.findIndex((item) => item === color);
    SOLUTION
  end

  def test_uses_includes
    assert_comments ["javascript.resistor-color.use_implicit_includes (essential)"], <<~SOLUTION
      const COLORS = ['black', 'brown', 'red'];

      export const colorCode = (color) => (COLORS.includes(color) ? COLORS.indexOf(color) : -1);
    SOLUTION
  end
end
