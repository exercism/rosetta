require "test_helper"

class TypeScriptTwoFerAnalysisTest < RosettaTest
  track "typescript"
  exercise "two-fer"

  def test_allows_a_named_return_type
    assert_comments [], <<~SOLUTION
      type Greeting = string;

      export function twoFer(name = 'you'): Greeting {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_allows_a_named_string_type
    assert_comments [], <<~SOLUTION
      type Name = string;

      export function twoFer(name: Name = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_allows_triple_equals
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you'): string {
        if (name.trim() === '') return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_checks_the_name_in_a_static_method
    assert_comments [["typescript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export class TwoFer {
        static twoFer(name?: string): string {
          return `One for ${name ? name : 'you'}, one for me.`;
        }
      }
    SOLUTION
  end

  def test_checks_the_name_is_missing
    assert_comments [["typescript.two-fer.optimise_default_value (actionable)", { parameter: "name" }]], <<~SOLUTION
      export function twoFer(name?: string): string {
        if (!name) {
          name = 'you';
        }
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_compares_with_double_equals
    assert_comments ["typescript.general.prefer_strict_equality (actionable)"], <<~SOLUTION
      export function twoFer(name = 'you'): string {
        if (name.trim() == '') return 'One for you, one for me.';
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_concatenates_text_after_the_name
    assert_comments ["typescript.general.prefer_templated_strings (actionable)"], <<~SOLUTION
      export const twoFer = (name = 'you'): string => name + ', one for me.';
    SOLUTION
  end

  def test_concatenates_text_before_the_name
    assert_comments ["typescript.general.prefer_templated_strings (actionable)"], <<~SOLUTION
      export const twoFer = (name = 'you'): string => 'One for ' + name;
    SOLUTION
  end

  def test_expected_solution_with_a_static_method
    assert_comments [], <<~SOLUTION
      export class TwoFer {
        static twoFer(name = 'you'): string {
          return `One for ${name}, one for me.`;
        }
      }
    SOLUTION
  end

  def test_expected_solution_with_an_arrow_function
    assert_comments [], <<~SOLUTION
      export const twoFer = (name = 'you'): string => `One for ${name}, one for me.`;
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export function twoFer(name = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_exports_in_a_list
    assert_comments ["typescript.two-fer.export_inline (informative)"], <<~SOLUTION
      const twoFer = (name = 'you'): string => `One for ${name}, one for me.`;

      export { twoFer };
    SOLUTION
  end

  def test_leaves_out_the_return_type_of_a_function
    expected = [
      ["typescript.general.prefer_explicit_return_type (actionable)", { signature: "function twoFer(name = 'you')" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name = 'you') {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_leaves_out_the_return_type_of_a_static_method
    expected = [
      ["typescript.general.prefer_explicit_return_type (actionable)", { signature: "static twoFer(name: string = 'you')" }]
    ]
    assert_comments expected, <<~SOLUTION
      export class TwoFer {
        static twoFer(name: string = 'you') {
          return `One for ${name}, one for me.`;
        }
      }
    SOLUTION
  end

  def test_leaves_out_the_return_type_of_an_arrow_function
    expected = [
      ["typescript.general.prefer_explicit_return_type (actionable)", { signature: "const twoFer = (name = 'you')" }]
    ]
    assert_comments expected, <<~SOLUTION
      export const twoFer = (name = 'you') => `One for ${name}, one for me.`;
    SOLUTION
  end

  def test_relies_on_nullish_coalescing
    expected = [
      [
        "typescript.two-fer.optimise_explicitly_default_value (actionable)",
        { parameter: "name", maybe_undefined_expression: "name" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export const twoFer = (name?: string): string => `One for ${name ?? 'you'}, one for me.`;
    SOLUTION
  end

  def test_relies_on_or
    expected = [
      [
        "typescript.two-fer.optimise_explicitly_default_value (actionable)",
        { parameter: "name", maybe_undefined_expression: "name" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      export const twoFer = (name?: string): string => `One for ${name || 'you'}, one for me.`;
    SOLUTION
  end

  def test_uses_a_rest_parameter_without_a_type
    expected = [
      ["typescript.general.unexpected_splat_args (actionable)", { "splat-arg.name": "names", "parameter.type": "any" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(...names): string {
        return `One for ${names[0] ?? 'you'}, one for me.`;
      }
    SOLUTION
  end

  def test_uses_a_rest_parameter
    expected = [
      ["typescript.general.unexpected_splat_args (actionable)", { "splat-arg.name": "names", "parameter.type": "string" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(...names: string[]): string {
        return `One for ${names[0] ?? 'you'}, one for me.`;
      }
    SOLUTION
  end

  def test_uses_the_boxed_boolean_type
    expected = [
      ["typescript.general.unexpected_boxed_type (essential)", { "boxed.type": "Boolean", "literal.type": "boolean" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name: Boolean = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_uses_the_boxed_number_type
    expected = [
      ["typescript.general.unexpected_boxed_type (essential)", { "boxed.type": "Number", "literal.type": "number" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name: Number = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_uses_the_boxed_object_type
    expected = [
      ["typescript.general.unexpected_boxed_type (essential)", { "boxed.type": "Object", "literal.type": "object" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name: Object = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end

  def test_uses_the_boxed_string_type
    expected = [
      ["typescript.general.unexpected_boxed_type (essential)", { "boxed.type": "String", "literal.type": "string" }]
    ]
    assert_comments expected, <<~SOLUTION
      export function twoFer(name: String = 'you'): string {
        return `One for ${name}, one for me.`;
      }
    SOLUTION
  end
end
