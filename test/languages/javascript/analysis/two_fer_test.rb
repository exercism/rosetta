require "test_helper"

class JavaScriptTwoFerAnalysisTest < RosettaTest
  track "javascript"
  exercise "two-fer"

  def test_allows_a_condition_on_something_else
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you') {
        if (name.length > 10) return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_allows_adding_numbers_in_a_template
    assert_comments [], <<~SOLUTION
      export const twoFer = (name = 'you', count = 1) => `One for ${name}, one for me.${count + 1}`;
    SOLUTION
  end

  def test_allows_or_with_another_default
    assert_comments [], <<~SOLUTION
      export const twoFer = (name = 'you') => `One for ${name || 'nobody'}, one for me.`;
    SOLUTION
  end

  def test_allows_several_conditions
    assert_comments [], <<~SOLUTION
      export function twoFer(name) {
        if (!name) name = 'you';
        else if (name === 'me') name = 'myself';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_allows_throw_with_another_message
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you') {
        if (name.length > 99) throw new Error('Name is too long');
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_allows_triple_equals
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you') {
        if (name.trim() === '') return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_checks_the_name_is_given
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name) {
        if (name) {
          return `One for ${name}, one for me.`;
        }
        return 'One for you, one for me.';
      }
    SOLUTION
  end

  def test_checks_the_name_is_missing
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name) {
        if (!name) {
          name = 'you';
        }
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_checks_the_name_with_a_ternary
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export const twoFer = (name) => `One for ${name ? name : 'you'}, one for me.`;
    SOLUTION
  end

  def test_compares_the_name_with_undefined_by_not_equals
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name) {
        if (name !== undefined) return `One for ${name}, one for me.`;
        return 'One for you, one for me.';
      }
    SOLUTION
  end

  def test_compares_the_name_with_undefined_using_double_equals
    expected = [
      "javascript.general.prefer_strict_equality (actionable)",
      ["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name) {
        if (name == undefined) name = 'you';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_compares_the_name_with_undefined
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name) {
        if (name === undefined) name = 'you';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_compares_undefined_with_the_name
    assert_comments [["javascript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name) {
        if (undefined === name) return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_compares_with_double_equals
    assert_comments ["javascript.general.prefer_strict_equality (actionable)"], <<~SOLUTION
      export function twoFer(name = 'you') {
        if (name.trim() == '') return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_compares_with_not_double_equals
    assert_comments ["javascript.general.prefer_strict_equality (actionable)"], <<~SOLUTION
      export function twoFer(name = 'you') {
        if (name.trim() != '') return `One for ${name}, one for me.`;
        return 'One for you, one for me.';
      }
    SOLUTION
  end

  def test_concatenates_text_after_the_name
    assert_comments ["javascript.general.prefer_templated_strings (actionable)"], <<~SOLUTION
      export const twoFer = (name = 'you') => name + ', one for me.';
    SOLUTION
  end

  def test_concatenates_text_before_the_name
    assert_comments ["javascript.general.prefer_templated_strings (actionable)"], <<~SOLUTION
      export const twoFer = (name = 'you') => 'One for ' + name;
    SOLUTION
  end

  def test_expected_solution_with_a_function
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you') {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const twoFer = (name = 'you') => `One for ${name}, one for me.`;
    SOLUTION
  end

  def test_exports_in_a_list
    assert_comments ["javascript.two-fer.export_inline (informative)"], <<~SOLUTION
      const twoFer = (name = 'you') => `One for ${name}, one for me.`;

      export { twoFer };
    SOLUTION
  end

  def test_leaves_in_stub_throw
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export function twoFer(name = 'you') {
        return `One for ${name}, one for me.`;
        throw new Error('Remove this line and implement the function');
      }
    SOLUTION
  end

  def test_relies_on_nullish_coalescing
    expected = [
      [
        "javascript.two-fer.optimise_explicity_default_value (actionable)",
        { parameter: "name", maybe_undefined_expression: "name" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export const twoFer = (name) => `One for ${name ?? 'you'}, one for me.`;
    SOLUTION
  end

  def test_relies_on_or
    expected = [
      [
        "javascript.two-fer.optimise_explicity_default_value (actionable)",
        { parameter: "name", maybe_undefined_expression: "name" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export const twoFer = (name) => `One for ${name || 'you'}, one for me.`;
    SOLUTION
  end

  def test_uses_a_rest_parameter
    expected = [
      ["javascript.general.unexpected_splat_args (actionable)", { "splat-arg.name": "names", "parameter.type": "any" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(...names) {
        return `One for ${names[0] ?? 'you'}, one for me.`;
      }
    SOLUTION
  end
end
