require "test_helper"

class JavaScriptRepresentationRulesTest < RosettaTest
  track "javascript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      const count = ;
    SOLUTION
  end

  def test_drops_comments_from_an_empty_file
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      // purposefully empty
    SOLUTION
      (program)
    REPRESENTATION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      export const add = (left, right) => {
        /* The sum */
        return left + right; // Done
      };
    SOLUTION
      export const add = (left, right) => {
        return left + right;
      };
    SAME
  end

  def test_drops_export_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left, right) {
        return left + right;
      }

      export { add };
    SOLUTION
      function add(left, right) {
        return left + right;
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import { sum, product as multiply } from './math';
      import total from './total';
      import * as shapes from './shapes';

      const count = 1;
    SOLUTION
      const count = 1;
    SAME
  end

  def test_drops_module_exports_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left, right) {
        return left + right;
      }

      module.exports = { add };
    SOLUTION
      function add(left, right) {
        return left + right;
      }
    SAME
  end

  def test_drops_reexports_of_names
    assert_same_representation <<~SOLUTION, <<~SAME
      function add(left, right) {
        return left + right;
      }

      export { add } from './add';
    SOLUTION
      function add(left, right) {
        return left + right;
      }
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      const fs = require('fs');
      var { sum } = require('./sum'), product = require('./product');

      const count = 1;
    SOLUTION
      const count = 1;
    SAME
  end

  def test_drops_shebang
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/env node
      const count = 1;
    SOLUTION
      const count = 1;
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

  def test_ignores_brackets_around_one_arrow_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      const double = (count) => count * 2;
    SOLUTION
      const double = count => count * 2;
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      const total = (price * count) + tax;
    SOLUTION
      const total = price * count + tax;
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
      const count = 1;;
    SOLUTION
      const count = 1;
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      const single = 'it\'s';
    SOLUTION
      const single = "it's";
    SAME
  end

  def test_ignores_escapes_in_templates
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const text = `one\ntwo`;
    SOLUTION
      const text = "one\ntwo";
    SAME
  end

  def test_ignores_escapes_of_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      const letters = "\x41B\u{43}";
    SOLUTION
      const letters = "ABC";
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
      function add(left,right){return left+right}
    SOLUTION
      function add(left, right) {
        return left + right;
      }
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~'SOLUTION', <<~SAME
      const text = "one\
      two";
    SOLUTION
      const text = "onetwo";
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
      const single = 'you';
      const double = "you";
      const template = `you`;
    SOLUTION
      const single = "you";
      const double = 'you';
      const template = 'you';
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      const text = "one\ttwo";
    SOLUTION
      const text = "one	two";
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      const items = [1, 2,];
      const point = { left: 1, right: 2, };
      add(1, 2,);
      function add(left, right,) {}
    SOLUTION
      const items = [1, 2];
      const point = { left: 1, right: 2 };
      add(1, 2);
      function add(left, right) {}
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      const count = 1
      const total = count + 1
    SOLUTION
      const count = 1;
      const total = count + 1;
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
    solution = { "car.js" => <<~CAR, "shop.js" => <<~SHOP }
      export const wheels = () => 4;
    CAR
      export const total = (items) => items.length;
    SHOP
    same = { "basket.js" => <<~BASKET, "vehicle.js" => <<~VEHICLE }
      export const total = (items) => items.length;
    BASKET
      export const wheels = () => 4;
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_bigints_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const count = 1n;
    SOLUTION
      const count = 1;
    DIFFERENT
  end

  def test_keeps_brackets_around_several_arrow_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const add = (left, right) => left;
    SOLUTION
      const add = left => left;
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const total = price * (count + tax);
    SOLUTION
      const total = price * count + tax;
    DIFFERENT
  end

  def test_keeps_declarations_that_do_more_than_require
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const fs = require('fs'), count = 1;
    SOLUTION
      const count = 1;
    DIFFERENT
  end

  def test_keeps_destructured_arrow_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const show = ({ count }) => count;
    SOLUTION
      const show = count => count;
    DIFFERENT
  end

  def test_keeps_each_substitution_in_templates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const show = (count) => `${count}`;
    SOLUTION
      const show = (count) => `${count}${count}`;
    DIFFERENT
  end

  def test_keeps_half_surrogate_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const text = "\uD83D";
    SOLUTION
      const text = "\\uD83D";
    DIFFERENT
  end

  def test_keeps_imports_without_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      import './setup';

      const count = 1;
    SOLUTION
      const count = 1;
    DIFFERENT
  end

  def test_keeps_module_exports_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT.chomp
      module.exports = { add: (left, right) => left + right };
    SOLUTION

    DIFFERENT
  end

  def test_keeps_module_exports_with_functions_and_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const subtract = (left, right) => left - right;

      module.exports = { subtract, add: (left, right) => left + right };
    SOLUTION
      const subtract = (left, right) => left - right;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const ratio = 1.5;
    SOLUTION
      const ratio = 1.6;
    DIFFERENT
  end

  def test_keeps_properties_of_required_modules
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const sum = require('./math').sum;
    SOLUTION
      const sum = require('./math');
    DIFFERENT
  end

  def test_keeps_reexports_of_everything
    refute_same_representation <<~SOLUTION, <<~DIFFERENT.chomp
      export * from './add';
    SOLUTION

    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const text = "a b";
    SOLUTION
      const text = "ab";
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

  def test_keeps_the_order_of_object_keys
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const point = { left: 1, right: 2 };
    SOLUTION
      const point = { right: 2, left: 1 };
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const left = 1;
      const right = 2;
    SOLUTION
      const right = 2;
      const left = 1;
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (count; limit;) {}
    SOLUTION
      for (; count; limit) {}
    DIFFERENT
  end

  def test_keeps_the_text_of_templates
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const greet = (name) => `Hello ${name}`;
    SOLUTION
      const greet = (name) => `Hello${name}`;
    DIFFERENT
  end

  def test_keeps_unknown_escapes_apart_from_escaped_backslashes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const text = "\q";
    SOLUTION
      const text = "\\q";
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      const text = "\q";
    SOLUTION
      const text = "q";
    DIFFERENT
  end

  def test_reads_module_files
    solution = { "solution.mjs" => <<~SOLUTION }
      export const total = (items) => items.length;
    SOLUTION
    assert_same_representation solution, <<~SAME
      export const total = (items) => items.length;
    SAME
  end
end
