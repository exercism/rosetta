require "test_helper"

class TypeScriptSnippetRulesTest < RosettaTest
  track "typescript"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      export const add = (left: number, right: number => left + right;
    SOLUTION
      // Adds two numbers
      export const add = (left: number, right: number => left + right;
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const one: number = 1;



      const two: number = 2;
    SOLUTION
      const one: number = 1;

      const two: number = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const url: string = 'https://example.com';
    SOLUTION
      const url: string = 'https://example.com';
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      'use strict';
      import { sum } from './sum';

      export const total = (items: number[]): number => sum(items);
    SOLUTION
      'use strict';
      import { sum } from './sum';

      export const total = (items: number[]): number => sum(items);
    SNIPPET
  end

  def test_keeps_interfaces_and_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      interface Point {
        left: number;
      }

      type Pair = [number, number];
    SOLUTION
      interface Point {
        left: number;
      }

      type Pair = [number, number];
    SNIPPET
  end

  def test_keeps_words_that_start_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export const range = (start: number, end: number): number[] => {
        let from = start;
        const as = 1;
        return [from, as, end];
      };
    SOLUTION
      export const range = (start: number, end: number): number[] => {
        let from = start;
        const as = 1;
        return [from, as, end];
      };
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /** Adds two numbers. */
      export const add = (left: number, right: number): number => left + right;
    SOLUTION
      export const add = (left: number, right: number): number => left + right;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      export const add = (left: number, right: number): number => left + right; // Adds two numbers
    SOLUTION
      export const add = (left: number, right: number): number => left + right;
    SNIPPET
  end

  def test_removes_comments_inside_interfaces
    assert_snippet <<~SOLUTION, <<~SNIPPET
      interface Point {
        // Distance from the left
        left: number;
        right: number; // Distance from the right
      }
    SOLUTION
      interface Point {
        left: number;
        right: number;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      export const add = (left: number, right: number): number => left + right;
    SOLUTION
      export const add = (left: number, right: number): number => left + right;
    SNIPPET
  end

  def test_skips_imports_over_several_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import {
        sum,
        product,
      } from './math';

      export const total = (items: number[]): number => sum(items);
    SOLUTION
      export const total = (items: number[]): number => sum(items);
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import { sum } from './sum';

      export const total = (items: number[]): number => sum(items);
    SOLUTION
      export const total = (items: number[]): number => sum(items);
    SNIPPET
  end

  def test_skips_type_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import type { Shape } from './shape';

      export const sides = (shape: Shape): number => shape.sides;
    SOLUTION
      export const sides = (shape: Shape): number => shape.sides;
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      const one: number = 1;


    SOLUTION
      const one: number = 1;
    SNIPPET
  end

  def test_lasagna_times
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /**
       * Lasagna cooking times.
       */
      import { sum } from './sum';
      import type { Layer } from './layer';



      // Minutes in the oven
      export const EXPECTED_MINUTES: number = 40; /* fixed */

      export function remainingMinutes(elapsed: number): number {
        // Time left
        return EXPECTED_MINUTES - elapsed;
      }

      export const total = (layers: Layer[]): number => sum(layers); // prep
    SOLUTION
      export const EXPECTED_MINUTES: number = 40;

      export function remainingMinutes(elapsed: number): number {
        return EXPECTED_MINUTES - elapsed;
      }

      export const total = (layers: Layer[]): number => sum(layers);
    SNIPPET
  end

  def test_interfaces_and_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      'use strict';
      import { sum } from './sum';

      /* A point on a line */
      interface Point {
        left: number; // distance
        // right is optional
        right?: number;
      }



      type Pair = [number, number];

      const url: string = 'https://example.com'; // the site
      export const total = (points: Point[]): number => sum(points.map((point) => point.left));
    SOLUTION
      'use strict';
      import { sum } from './sum';

      interface Point {
        left: number;
        right?: number;
      }

      type Pair = [number, number];

      const url: string = 'https://example.com';
      export const total = (points: Point[]): number => sum(points.map((point) => point.left));
    SNIPPET
  end

  def test_list_totals
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import {
        sum,
        product,
      } from './math';
      import * as shapes from './shapes';

      // The prices
      /**
       * Totals a list.
       * @param items the numbers
       */
      export function total(items: number[]): number {
        let from: number = 0;
        const as: number = sum(items); // all
        return from + as;
      }

      export { total as default };
    SOLUTION
      export function total(items: number[]): number {
        let from: number = 0;
        const as: number = sum(items);
        return from + as;
      }

      export { total as default };
    SNIPPET
  end
end
