require "test_helper"

class JavaScriptRepresentationNamesTest < RosettaTest
  track "javascript"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 10;
      const clamp = (value) => Math.min(value, limit);
    SOLUTION
      const max = 10;
      const cap = (number) => Math.min(number, max);
    SAME
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        const shout = (word) => word.toUpperCase();
      SOLUTION
      placeholders: %w[shout word],
      unchanged: %w[toUpperCase]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        const biggest = Math.max(1, 2);
        console.log(biggest);
      SOLUTION
      placeholders: %w[biggest],
      unchanged: %w[Math max console log]
    )
  end

  def test_keeps_names_from_imports
    assert_names(
      <<~SOLUTION,
        import { order } from './grocer';

        const items = order();
      SOLUTION
      placeholders: %w[items],
      unchanged: %w[order]
    )
  end

  def test_keeps_names_from_require
    assert_names(
      <<~SOLUTION,
        const { order } = require('./grocer');

        const items = order();
      SOLUTION
      placeholders: %w[items],
      unchanged: %w[order]
    )
  end

  def test_renames_arrow_function_parameters
    assert_names(
      <<~SOLUTION,
        const names = items.map(item => item.name);
      SOLUTION
      placeholders: %w[names item],
      unchanged: %w[items map name]
    )
  end

  def test_renames_assigned_variables
    assert_names(
      <<~SOLUTION,
        total = 3;
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter {}
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[]
    )
  end

  def test_renames_class_expressions
    assert_names(
      <<~SOLUTION,
        const Total = class Sum {};
      SOLUTION
      placeholders: %w[Total Sum],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_loop_variables
    assert_names(
      <<~SOLUTION,
        for (const [key, value] of entries) {}
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[entries]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        try {
          run();
        } catch (error) {
          report(error);
        }
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run report]
    )
  end

  def test_renames_exported_names
    assert_names(
      <<~SOLUTION,
        export const COLORS = ['black', 'brown'];
        export function colorCode(color) {
          return COLORS.indexOf(color);
        }
        export class Palette {}
      SOLUTION
      placeholders: %w[COLORS colorCode color Palette],
      unchanged: %w[indexOf]
    )
  end

  def test_renames_private_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
          #count = 0;
        }
      SOLUTION
      placeholders: %w[Counter #count],
      unchanged: %w[]
    )
  end

  def test_renames_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
          static limit = 10;
          total = 0;
        }
      SOLUTION
      placeholders: %w[Counter limit total],
      unchanged: %w[]
    )
  end

  def test_renames_function_declarations
    assert_names(
      <<~SOLUTION,
        function area(width, height) {
          return width * height;
        }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[]
    )
  end

  def test_renames_generator_declarations
    assert_names(
      <<~SOLUTION,
        function* ids() {
          yield 1;
        }
      SOLUTION
      placeholders: %w[ids],
      unchanged: %w[]
    )
  end

  def test_renames_function_expressions
    assert_names(
      <<~SOLUTION,
        const volume = function cube(side) {
          return side ** 3;
        };
      SOLUTION
      placeholders: %w[volume cube side],
      unchanged: %w[]
    )
  end

  def test_renames_generator_expressions
    assert_names(
      <<~SOLUTION,
        const counter = function* countdown() {
          yield 1;
        };
      SOLUTION
      placeholders: %w[counter countdown],
      unchanged: %w[]
    )
  end

  def test_renames_getters_and_setters
    assert_names(
      <<~SOLUTION,
        class Counter {
          get size() {
            return 1;
          }
          set size(value) {}
        }
      SOLUTION
      placeholders: %w[Counter size value],
      unchanged: %w[]
    )
  end

  def test_renames_keys_with_the_name_of_a_variable
    assert_names(
      <<~SOLUTION,
        const count = 1;
        const box = { count: 2 };
      SOLUTION
      placeholders: %w[count box],
      unchanged: %w[]
    )
  end

  def test_renames_properties_read_with_the_name_of_a_variable
    assert_names(
      <<~SOLUTION,
        const count = 1;
        const total = box.count;
      SOLUTION
      placeholders: %w[count total],
      unchanged: %w[box]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        outer: for (const row of rows) {
          continue outer;
        }
      SOLUTION
      placeholders: %w[outer row],
      unchanged: %w[rows]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        function max(items) {}
      SOLUTION
      placeholders: %w[max items],
      unchanged: %w[]
    )
  end

  def test_renames_library_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        class Shape {
          constructor() {}
          toString() {}
        }
      SOLUTION
      placeholders: %w[Shape constructor toString],
      unchanged: %w[]
    )
  end

  def test_renames_for_of_variables
    assert_names(
      <<~SOLUTION,
        for (const item of items) {}
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items]
    )
  end

  def test_renames_for_in_variables
    assert_names(
      <<~SOLUTION,
        for (const key in lookup) {}
      SOLUTION
      placeholders: %w[key],
      unchanged: %w[lookup]
    )
  end

  def test_renames_for_loop_counters
    assert_names(
      <<~SOLUTION,
        for (let index = 0; index < 3; index++) {}
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Shop {
          total(items) {
            return items.length;
          }
          static create() {
            return new Shop();
          }
        }
      SOLUTION
      placeholders: %w[Shop total items create],
      unchanged: %w[length]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        function greet(name, greeting = 'Hello', ...others) {}
      SOLUTION
      placeholders: %w[greet name greeting others],
      unchanged: %w[]
    )
  end

  def test_renames_patterns_in_parameters
    assert_names(
      <<~SOLUTION,
        function area({ width, height }, [first]) {}
      SOLUTION
      placeholders: %w[area width height first],
      unchanged: %w[]
    )
  end

  def test_renames_properties_set_on_this
    assert_names(
      <<~SOLUTION,
        class Counter {
          constructor() {
            this.count = 0;
          }
        }
      SOLUTION
      placeholders: %w[Counter constructor count],
      unchanged: %w[]
    )
  end

  def test_renames_shorthand_properties_with_their_variable
    assert_names(
      <<~SOLUTION,
        const count = 1;
        const box = { count };
      SOLUTION
      placeholders: %w[count box],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_array_patterns
    assert_names(
      <<~SOLUTION,
        const [first, second, ...rest] = items;
      SOLUTION
      placeholders: %w[first second rest],
      unchanged: %w[items]
    )
  end

  def test_renames_variables_in_object_patterns
    assert_names(
      <<~SOLUTION,
        const { count, size: width, limit = 3 } = box;
      SOLUTION
      placeholders: %w[count width limit],
      unchanged: %w[size box]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        const price = 2;
        let count = 3;
        var total = price * count;
      SOLUTION
      placeholders: %w[price count total],
      unchanged: %w[]
    )
  end
end
