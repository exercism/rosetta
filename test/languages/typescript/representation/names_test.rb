require "test_helper"

class TypeScriptRepresentationNamesTest < RosettaTest
  track "typescript"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit: number = 10;
      const clamp = (value: number): number => Math.min(value, limit);
    SOLUTION
      const max: number = 10;
      const cap = (number: number): number => Math.min(number, max);
    SAME
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        const shout = (word: string): string => word.toUpperCase();
      SOLUTION
      placeholders: %w[shout word],
      unchanged: %w[toUpperCase]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        const biggest: number = Math.abs(-1);
        console.log(biggest.toFixed(2));
      SOLUTION
      placeholders: %w[biggest],
      unchanged: %w[Math abs console log toFixed]
    )
  end

  def test_keeps_library_types
    assert_names(
      <<~SOLUTION,
        const items: Array<number> = [];
      SOLUTION
      placeholders: %w[items],
      unchanged: %w[Array]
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

  def test_renames_class_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
          private count = 0;
          readonly limit: number = 10;
        }
      SOLUTION
      placeholders: %w[Counter count limit],
      unchanged: %w[]
    )
  end

  def test_renames_private_class_fields
    assert_names(
      <<~SOLUTION,
        class Counter {
          #total = 0;
        }
      SOLUTION
      placeholders: %w[Counter #total],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter<Item> {}
      SOLUTION
      placeholders: %w[Counter Item],
      unchanged: %w[]
    )
  end

  def test_renames_abstract_classes
    assert_names(
      <<~SOLUTION,
        abstract class Shape {
          abstract area(): number;
        }
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[]
    )
  end

  def test_renames_enums
    assert_names(
      <<~SOLUTION,
        enum Color {
          Red,
          Green = 2,
        }
        const favourite = Color.Green;
      SOLUTION
      placeholders: %w[Color Red Green favourite],
      unchanged: %w[]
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

  def test_renames_exported_types
    assert_names(
      <<~SOLUTION,
        export interface Shape {
          sides: number;
        }
        export enum Color {
          Red,
        }
      SOLUTION
      placeholders: %w[Shape sides Color Red],
      unchanged: %w[]
    )
  end

  def test_renames_function_signatures
    assert_names(
      <<~SOLUTION,
        function area(width: number): number;
        function area(width: number, height: number): number;
        function area(width: number, height?: number): number {
          return width * (height ?? width);
        }
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        function area(width: number): number {
          return width;
        }
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[]
    )
  end

  def test_renames_generators
    assert_names(
      <<~SOLUTION,
        function* ids() {}
      SOLUTION
      placeholders: %w[ids],
      unchanged: %w[]
    )
  end

  def test_renames_function_expressions
    assert_names(
      <<~SOLUTION,
        const volume = function cube(side: number) {
          return side;
        };
      SOLUTION
      placeholders: %w[volume cube side],
      unchanged: %w[]
    )
  end

  def test_renames_index_signatures
    assert_names(
      <<~SOLUTION,
        type Totals = { [key: string]: number };
      SOLUTION
      placeholders: %w[Totals key],
      unchanged: %w[]
    )
  end

  def test_renames_inferred_types
    assert_names(
      <<~SOLUTION,
        type Element<List> = List extends Array<infer Item> ? Item : never;
      SOLUTION
      placeholders: %w[Element List Item],
      unchanged: %w[Array]
    )
  end

  def test_renames_interfaces
    assert_names(
      <<~SOLUTION,
        interface Shape {
          sides: number;
          area(): number;
        }
      SOLUTION
      placeholders: %w[Shape sides area],
      unchanged: %w[]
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
        class Shape {
          toString(): string {
            return '';
          }
        }
      SOLUTION
      placeholders: %w[Shape toString],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for (const item of items) {}
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items]
    )
  end

  def test_renames_mapped_type_keys
    assert_names(
      <<~SOLUTION,
        type Flags = { [Key in Names]: boolean };
      SOLUTION
      placeholders: %w[Flags Key],
      unchanged: %w[Names]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        class Shop {
          total(items: number[]): number {
            return items.length;
          }
        }
      SOLUTION
      placeholders: %w[Shop total items],
      unchanged: %w[length]
    )
  end

  def test_renames_optional_parameters
    assert_names(
      <<~SOLUTION,
        function greet(name?: string, ...others: string[]): string {
          return `Hello ${name}`;
        }
      SOLUTION
      placeholders: %w[greet name others],
      unchanged: %w[]
    )
  end

  def test_renames_parameter_properties
    assert_names(
      <<~SOLUTION,
        class Counter {
          constructor(private total: number) {}

          get(): number {
            return this.total;
          }
        }
      SOLUTION
      placeholders: %w[Counter constructor total get],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        function greet(name: string, greeting: string = 'Hello'): string {
          return greeting + name;
        }
      SOLUTION
      placeholders: %w[greet name greeting],
      unchanged: %w[]
    )
  end

  def test_renames_array_patterns
    assert_names(
      <<~SOLUTION,
        const [first, second = 2] = items;
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[items]
    )
  end

  def test_renames_object_patterns
    assert_names(
      <<~SOLUTION,
        const { count, size: width } = box;
      SOLUTION
      placeholders: %w[count width],
      unchanged: %w[size box]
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

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        type Pair<Item> = [Item, Item];
      SOLUTION
      placeholders: %w[Pair Item],
      unchanged: %w[]
    )
  end

  def test_renames_type_parameters
    assert_names(
      <<~SOLUTION,
        function first<Item>(items: Item[]): Item {
          return items[0];
        }
      SOLUTION
      placeholders: %w[first Item items],
      unchanged: %w[]
    )
  end

  def test_renames_type_predicates
    assert_names(
      <<~SOLUTION,
        function isText(value: unknown): value is string {
          return typeof value === 'string';
        }
      SOLUTION
      placeholders: %w[isText value],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        const price: number = 2;
        let count = 3;
        count = price;
      SOLUTION
      placeholders: %w[price count],
      unchanged: %w[]
    )
  end
end
