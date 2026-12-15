require "test_helper"

class SwiftRepresentationNamesTest < RosettaTest
  track "swift"

  def test_renames_capture_list_names
    assert_names(
      <<~SOLUTION,
        let show = { [total = sum] in total }
      SOLUTION
      placeholders: %w[show total],
      unchanged: %w[sum]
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

  def test_renames_closure_parameters
    assert_names(
      <<~SOLUTION,
        let add = { left, right in left + right }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_enum_associated_value_labels
    assert_names(
      <<~SOLUTION,
        enum Shape { case circle(radius: Double) }
      SOLUTION
      placeholders: %w[Shape circle radius],
      unchanged: %w[Double]
    )
  end

  def test_renames_enum_cases
    assert_names(
      <<~SOLUTION,
        enum Color { case red, green }
      SOLUTION
      placeholders: %w[Color red green],
      unchanged: %w[]
    )
  end

  def test_renames_enums
    assert_names(
      <<~SOLUTION,
        enum Color {}
      SOLUTION
      placeholders: %w[Color],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        func run() {
            do { try load() } catch let error { step(error) }
        }
      SOLUTION
      placeholders: %w[run error],
      unchanged: %w[load step]
    )
  end

  def test_renames_functions_parameters_and_labels
    assert_names(
      <<~SOLUTION,
        func add(_ left: Int, to right: Int) -> Int { left + right }
      SOLUTION
      placeholders: %w[add left to right],
      unchanged: %w[Int]
    )
  end

  def test_renames_if_let_variables
    assert_names(
      <<~SOLUTION,
        func run(value: Int?) {
            if let count = value { step(count) }
        }
      SOLUTION
      placeholders: %w[run value count],
      unchanged: %w[Int step]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        func run(count: Int) {
            for item in 0..<count {}
        }
      SOLUTION
      placeholders: %w[run count item],
      unchanged: %w[Int]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        struct Shape {
            func area() -> Int { 1 }
        }
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[Int]
    )
  end

  def test_renames_names_bound_by_case_let
    assert_names(
      <<~SOLUTION,
        func run(pair: (Int, Int)) {
            switch pair {
            case let (left, right): step(left, right)
            }
        }
      SOLUTION
      placeholders: %w[run pair left right],
      unchanged: %w[Int step]
    )
  end

  def test_renames_names_bound_by_guard_let
    assert_names(
      <<~SOLUTION,
        func run(value: Int?) {
            guard let count = value else { return }
            step(count)
        }
      SOLUTION
      placeholders: %w[run value count],
      unchanged: %w[Int step]
    )
  end

  def test_renames_names_bound_by_let_before_cases
    assert_names(
      <<~SOLUTION,
        func run(value: Int?) {
            switch value {
            case let .some(count): step(count)
            default: break
            }
        }
      SOLUTION
      placeholders: %w[run value count],
      unchanged: %w[Int some step]
    )
  end

  def test_renames_names_bound_by_let_inside_cases
    assert_names(
      <<~SOLUTION,
        func run(value: Int?) {
            switch value {
            case .some(let count): step(count)
            default: break
            }
        }
      SOLUTION
      placeholders: %w[run value count],
      unchanged: %w[Int some step]
    )
  end

  def test_renames_names_bound_by_tuple_loops
    assert_names(
      <<~SOLUTION,
        func run(pairs: [(Int, Int)]) {
            for (left, right) in pairs {}
        }
      SOLUTION
      placeholders: %w[run pairs left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_names_bound_by_while_let
    assert_names(
      <<~SOLUTION,
        func run() {
            while let line = next() { step(line) }
        }
      SOLUTION
      placeholders: %w[run line],
      unchanged: %w[next step]
    )
  end

  def test_renames_properties
    assert_names(
      <<~SOLUTION,
        struct Point {
            var left: Int
            let right: Int
        }
      SOLUTION
      placeholders: %w[Point left right],
      unchanged: %w[Int]
    )
  end

  def test_renames_protocol_requirements
    assert_names(
      <<~SOLUTION,
        protocol Shape {
            func area() -> Int
            var width: Int { get }
        }
      SOLUTION
      placeholders: %w[Shape area width],
      unchanged: %w[Int]
    )
  end

  def test_renames_protocols_and_associated_types
    assert_names(
      <<~SOLUTION,
        protocol Stack { associatedtype Item }
      SOLUTION
      placeholders: %w[Stack Item],
      unchanged: %w[]
    )
  end

  def test_renames_setter_parameters
    assert_names(
      <<~SOLUTION,
        struct Counter {
            var count: Int {
                get { 1 }
                set(next) { step(next) }
            }
        }
      SOLUTION
      placeholders: %w[Counter count next],
      unchanged: %w[Int step]
    )
  end

  def test_renames_statement_labels
    assert_names(
      <<~SOLUTION,
        func run(count: Int) {
            outer: for item in 0..<count {
                if item > 2 { break outer }
            }
        }
      SOLUTION
      placeholders: %w[run count outer item],
      unchanged: %w[Int]
    )
  end

  def test_renames_structs_and_type_parameters
    assert_names(
      <<~SOLUTION,
        struct Box<Item> {}
      SOLUTION
      placeholders: %w[Box Item],
      unchanged: %w[]
    )
  end

  def test_renames_tuple_labels
    assert_names(
      <<~SOLUTION,
        let player: (name: String, score: Int) = (name: "a", score: 1)
      SOLUTION
      placeholders: %w[player name score],
      unchanged: %w[String Int]
    )
  end

  def test_renames_type_aliases
    assert_names(
      <<~SOLUTION,
        typealias Grid = [[Int]]
      SOLUTION
      placeholders: %w[Grid],
      unchanged: %w[Int]
    )
  end

  def test_renames_variables_in_tuple_patterns
    assert_names(
      <<~SOLUTION,
        let (left, right) = (1, 2)
      SOLUTION
      placeholders: %w[left right],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        func run() {
            let count = 1
            var total = count
        }
      SOLUTION
      placeholders: %w[run count total],
      unchanged: %w[]
    )
  end

  def test_keeps_library_names_from_imports
    assert_names(
      <<~SOLUTION,
        import Foundation

        func root(count: Double) -> Double { sqrt(count) }
      SOLUTION
      placeholders: %w[root count],
      unchanged: %w[Double sqrt]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        func shout(text: String) -> String { text.uppercased() }
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[String uppercased]
    )
  end

  def test_keeps_names_compared_in_switch
    assert_names(
      <<~SOLUTION,
        func run(value: Int) {
            switch value {
            case limit: step()
            default: break
            }
        }
      SOLUTION
      placeholders: %w[run value],
      unchanged: %w[limit step Int]
    )
  end
end
