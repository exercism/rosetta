require "test_helper"

class JavaScriptSnippetRulesTest < RosettaTest
  track "javascript"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      export const add = (left, right => left + right;
    SOLUTION
      // Adds two numbers
      export const add = (left, right => left + right;
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const one = 1;



      const two = 2;
    SOLUTION
      const one = 1;

      const two = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const url = 'https://example.com';
    SOLUTION
      const url = 'https://example.com';
    SNIPPET
  end

  def test_keeps_comment_markers_in_templates
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const note = `Total /* so far */ is ${total}`;
    SOLUTION
      const note = `Total /* so far */ is ${total}`;
    SNIPPET
  end

  def test_keeps_export_lists
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const total = (items) => items.length;

      export { total };
    SOLUTION
      const total = (items) => items.length;

      export { total };
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      'use strict';
      import { sum } from './sum';

      export const total = (items) => sum(items);
    SOLUTION
      'use strict';
      import { sum } from './sum';

      export const total = (items) => sum(items);
    SNIPPET
  end

  def test_keeps_require
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const { sum } = require('./sum');

      module.exports.total = (items) => sum(items);
    SOLUTION
      const { sum } = require('./sum');

      module.exports.total = (items) => sum(items);
    SNIPPET
  end

  def test_keeps_shebang
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env node
      console.log('Hello');
    SOLUTION
      #!/usr/bin/env node
      console.log('Hello');
    SNIPPET
  end

  def test_keeps_words_that_start_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export const range = (start, end) => {
        let from = start;
        const as = 'x';
        return [from, as, end];
      };
    SOLUTION
      export const range = (start, end) => {
        let from = start;
        const as = 'x';
        return [from, as, end];
      };
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      export const add = (left, right) => left + right;
    SOLUTION
      export const add = (left, right) => left + right;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export const add = (left, right) => left + right; // Adds two numbers
    SOLUTION
      export const add = (left, right) => left + right;
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export function add(left, right) {
        // Adds two numbers
        return left + right;
      }
    SOLUTION
      export function add(left, right) {
        return left + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      export const add = (left, right) => left + right;
    SOLUTION
      export const add = (left, right) => left + right;
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /**
       * Adds two numbers.
       * @param {number} left
       * @param {number} right
       */
      export const add = (left, right) => left + right;
    SOLUTION
      export const add = (left, right) => left + right;
    SNIPPET
  end

  def test_skips_default_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import sum from './sum';

      export const total = (items) => sum(items);
    SOLUTION
      export const total = (items) => sum(items);
    SNIPPET
  end

  def test_skips_imports_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import {
        sum,
        product,
      } from './math';

      export const total = (items) => sum(items);
    SOLUTION
      export const total = (items) => sum(items);
    SNIPPET
  end

  def test_skips_imports_without_names
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import './setup';

      export const total = (items) => items.length;
    SOLUTION
      export const total = (items) => items.length;
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import { sum } from './sum';

      export const total = (items) => sum(items);
    SOLUTION
      export const total = (items) => sum(items);
    SNIPPET
  end

  def test_skips_namespace_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import * as math from './math';

      export const total = (items) => math.sum(items);
    SOLUTION
      export const total = (items) => math.sum(items);
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      const one = 1;


    SOLUTION
      const one = 1;
    SNIPPET
  end

  def test_lasagna_times
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /**
       * Lasagna cooking times.
       */
      import { sum } from './sum';
      import * as clock from './clock';



      // Minutes in the oven
      export const EXPECTED_MINUTES = 40; /* fixed */

      export function remainingMinutes(elapsed) {
        // Time left
        return EXPECTED_MINUTES - elapsed;
      }

      export const totalMinutes = (layers, elapsed) => sum([layers * 2, elapsed]); // prep and baking
    SOLUTION
      export const EXPECTED_MINUTES = 40;

      export function remainingMinutes(elapsed) {
        return EXPECTED_MINUTES - elapsed;
      }

      export const totalMinutes = (layers, elapsed) => sum([layers * 2, elapsed]);
    SNIPPET
  end

  def test_script_with_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #!/usr/bin/env node
      'use strict';
      const { sum } = require('./sum');

      /* Hello */
      const url = 'https://example.com'; // the site



      const note = `Total /* so far */ is ${sum([1, 2])}`;

      module.exports.report = () => console.log(url, note);
    SOLUTION
      #!/usr/bin/env node
      'use strict';
      const { sum } = require('./sum');

      const url = 'https://example.com';

      const note = `Total /* so far */ is ${sum([1, 2])}`;

      module.exports.report = () => console.log(url, note);
    SNIPPET
  end

  def test_list_totals
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import {
        sum,
        product,
      } from './math';
      import defaultRate from './rate';

      // The prices
      /**
       * Totals a list.
       * @param {number[]} items
       */
      export function total(items) {
        let from = 0;
        const as = sum(items); // all
        return from + as;
      }

      export { total as default };
    SOLUTION
      export function total(items) {
        let from = 0;
        const as = sum(items);
        return from + as;
      }

      export { total as default };
    SNIPPET
  end
end
