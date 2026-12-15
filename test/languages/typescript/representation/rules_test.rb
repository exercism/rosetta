require "test_helper"

class TypeScriptRepresentationRulesTest < RosettaTest
  track "typescript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      const count: number = ;
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      export const add = (left: number, right: number): number => {
        /* The sum */
        return left + right; // Done
      };
    SOLUTION
      export const add = (left: number, right: number): number => {
        return left + right;
      };
    SAME
  end

  def test_drops_empty_statements_in_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      if (ready) { run();; }
    SOLUTION
      if (ready) { run(); }
    SAME
  end

  def test_drops_export_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left: number, right: number): number {
        return left + right;
      }

      export { add };
    SOLUTION
      function add(left: number, right: number): number {
        return left + right;
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import { sum } from './math';
      import total from './total';
      import * as shapes from './shapes';

      const count: number = 1;
    SOLUTION
      const count: number = 1;
    SAME
  end

  def test_drops_module_exports_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left: number, right: number): number {
        return left + right;
      }

      module.exports = { add };
    SOLUTION
      function add(left: number, right: number): number {
        return left + right;
      }
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      const fs = require('fs');

      const count: number = 1;
    SOLUTION
      const count: number = 1;
    SAME
  end

  def test_drops_shebang
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/env node
      const count: number = 1;
    SOLUTION
      const count: number = 1;
    SAME
  end

  def test_drops_type_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import type { Shape } from './shape';

      const count: number = 1;
    SOLUTION
      const count: number = 1;
    SAME
  end

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = .5;
    SOLUTION
      const rate = 0.5;
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0b11;
    SOLUTION
      const limit = 3;
    SAME
  end

  def test_ignores_brackets_around_one_untyped_arrow_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      const double = (count) => count * 2;
    SOLUTION
      const double = count => count * 2;
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      const total: number = (price * count) + tax;
    SOLUTION
      const total: number = price * count + tax;
    SAME
  end

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = 1.0;
    SOLUTION
      const rate = 1;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 1_000;
    SOLUTION
      const limit = 1000;
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      const count: number = 1;;
    SOLUTION
      const count: number = 1;
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      const text: string = 'it\'s';
    SOLUTION
      const text: string = "it's";
    SAME
  end

  def test_ignores_escapes_in_templates
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const text: string = `one\ntwo`;
    SOLUTION
      const text: string = "one\ntwo";
    SAME
  end

  def test_ignores_escapes_of_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      const letters: string = "\x41B\u{43}";
    SOLUTION
      const letters: string = "ABC";
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = 1e3;
    SOLUTION
      const rate = 1000;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0x1F;
    SOLUTION
      const limit = 31;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left:number,right:number):number{return left+right}
    SOLUTION
      function add(left: number, right: number): number {
        return left + right;
      }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0o17;
    SOLUTION
      const limit = 15;
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      const single: string = 'you';
      const double: string = "you";
      const template: string = `you`;
    SOLUTION
      const single: string = "you";
      const double: string = 'you';
      const template: string = 'you';
    SAME
  end

  def test_ignores_separators_in_interfaces
    assert_same_representation <<~SOLUTION, <<~SAME
      interface Point {
        left: number;
        right: number;
      }
    SOLUTION
      interface Point {
        left: number,
        right: number,
      }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      const items: number[] = [1, 2,];
      add(1, 2,);
      function add(left: number, right: number,): number {
        return left + right;
      }
    SOLUTION
      const items: number[] = [1, 2];
      add(1, 2);
      function add(left: number, right: number): number {
        return left + right;
      }
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      const count: number = 1
      const total: number = count + 1
    SOLUTION
      const count: number = 1;
      const total: number = count + 1;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = 1.50;
    SOLUTION
      const rate = 1.5;
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "car.ts" => <<~CAR, "shop.ts" => <<~SHOP }
      export const wheels = (): number => 4;
    CAR
      export const total = (items: number[]): number => items.length;
    SHOP
    same = { "basket.ts" => <<~BASKET, "vehicle.ts" => <<~VEHICLE }
      export const total = (items: number[]): number => items.length;
    BASKET
      export const wheels = (): number => 4;
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_access_modifiers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Counter {
        private count = 1;
      }
    SOLUTION
      class Counter {
        public count = 1;
      }
    DIFFERENT
  end

  def test_keeps_array_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const names: string = '';
    SOLUTION
      const names: string[] = '';
    DIFFERENT
  end

  def test_keeps_bigints_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const count = 1n;
    SOLUTION
      const count = 1;
    DIFFERENT
  end

  def test_keeps_brackets_around_a_typed_arrow_parameter
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const double = (count: number) => count * 2;
    SOLUTION
      const double = count => count * 2;
    DIFFERENT
  end

  def test_keeps_brackets_around_several_arrow_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const first = (left, right) => left;
    SOLUTION
      const first = left => left;
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const total: number = price * (count + tax);
    SOLUTION
      const total: number = price * count + tax;
    DIFFERENT
  end

  def test_keeps_enum_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum Color {
        Black = 0,
      }
    SOLUTION
      enum Color {
        Black = 1,
      }
    DIFFERENT
  end

  def test_keeps_half_surrogate_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const text: string = "\uD83D";
    SOLUTION
      const text: string = "\\uD83D";
    DIFFERENT
  end

  def test_keeps_imports_without_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      import './setup';

      const count: number = 1;
    SOLUTION
      const count: number = 1;
    DIFFERENT
  end

  def test_keeps_interfaces_apart_from_type_aliases
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      interface Point {
        left: number;
      }
    SOLUTION
      type Point = {
        left: number;
      };
    DIFFERENT
  end

  def test_keeps_module_exports_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT.chomp
      module.exports = { add: (left: number, right: number): number => left + right };
    SOLUTION

    DIFFERENT
  end

  def test_keeps_readonly_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Counter {
        count = 1;
      }
    SOLUTION
      class Counter {
        readonly count = 1;
      }
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const text: string = "a b";
    SOLUTION
      const text: string = "ab";
    DIFFERENT
  end

  def test_keeps_the_empty_parts_of_a_for
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (;; count++) {}
    SOLUTION
      for (count++;;) {}
    DIFFERENT
  end

  def test_keeps_the_empty_test_of_a_for
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (; count++;) {}
    SOLUTION
      for (count++;;) {}
    DIFFERENT
  end

  def test_keeps_the_keys_of_objects
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const point = { left: 1 };
    SOLUTION
      const point = { right: 1 };
    DIFFERENT
  end

  def test_keeps_the_substitutions_of_templates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const show = (count: number, total: number): string => `${count}`;
    SOLUTION
      const show = (count: number, total: number): string => `${total}`;
    DIFFERENT
  end

  def test_keeps_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      function double(count: number): number {
        return count * 2;
      }
    SOLUTION
      function double(count: number): string {
        return count * 2;
      }
    DIFFERENT
  end
end
