require "test_helper"

class SwiftRepresentationRulesTest < RosettaTest
  track "swift"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      func add(left: Int, {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      func add(left: Int, right: Int) -> Int {
          /* The sum */
          return left + right // done
      }
    SOLUTION
      func add(left: Int, right: Int) -> Int {
          return left + right
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Adds two numbers.
      func add(left: Int, right: Int) -> Int { left + right }
    SOLUTION
      func add(left: Int, right: Int) -> Int { left + right }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Foundation

      func root(count: Double) -> Double { sqrt(count) }
    SOLUTION
      func root(count: Double) -> Double { sqrt(count) }
    SAME
  end

  def test_ignores_backticks_around_names
    assert_same_representation <<~SOLUTION, <<~SAME
      let `count` = 1
    SOLUTION
      let count = 1
    SAME
  end

  def test_ignores_brackets_around_closure_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      let add = { (left, right) in left + right }
    SOLUTION
      let add = { left, right in left + right }
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      func larger(left: Int, right: Int) -> Int {
          if (left > right) { return left }
          return right
      }
    SOLUTION
      func larger(left: Int, right: Int) -> Int {
          if left > right { return left }
          return right
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = (left * right) + 1
    SOLUTION
      let total = left * right + 1
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(left: Int, right: Int) -> Int {
          return left + right
      }
    SOLUTION
      func add(left: Int,
               right: Int) -> Int {

        return left   +   right

      }
    SAME
  end

  def test_ignores_spaces_around_products_of_three
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = left*2*right
    SOLUTION
      let total = left * 2 * right
    SAME
  end

  def test_ignores_spaces_around_products
    assert_same_representation <<~SOLUTION, <<~SAME
      let total = left*right + 1
    SOLUTION
      let total = left * right + 1
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      let items = [1, 2,]
    SOLUTION
      let items = [1, 2]
    SAME
  end

  def test_ignores_trailing_commas_in_dictionaries
    assert_same_representation <<~SOLUTION, <<~SAME
      let scores = ["a": 1,]
    SOLUTION
      let scores = ["a": 1]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(left: Int, right: Int) -> Int {
          return left + right
      }
    SOLUTION
      func add(left: Int, right: Int) -> Int {
          return left + right;
      }
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let total = (left + right) * 2
    SOLUTION
      let total = left + right * 2
    DIFFERENT
  end

  def test_keeps_else_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func run(count: Int) {
          if count > 0 { step() } else { stop() }
      }
    SOLUTION
      func run(count: Int) {
          if count > 0 { step() }
      }
    DIFFERENT
  end

  def test_keeps_enum_cases_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      enum Color { case red, blue }
      let color = Color.red
    SOLUTION
      enum Color { case red, blue }
      let color = Color.blue
    DIFFERENT
  end

  def test_keeps_first_apart_from_subscripts
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func head(count: Int) -> Int { [count][0] }
    SOLUTION
      func head(count: Int) -> Int { [count].first! }
    DIFFERENT
  end

  def test_keeps_implicit_members_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let same = color == .red
    SOLUTION
      let same = color == red
    DIFFERENT
  end

  def test_keeps_let_patterns_apart_from_values
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func run(count: Int) {
          switch count {
          case let other: step(other)
          }
      }
    SOLUTION
      func run(count: Int) {
          switch count {
          case other: step(other)
          }
      }
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func next(count: Int) -> Int { count + 1 }
    SOLUTION
      func next(count: Int) -> Int { count - 1 }
    DIFFERENT
  end

  def test_keeps_optional_bindings_apart_from_conditions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func run(value: Int?, ready: Bool) {
          if let count = value, ready { step() }
      }
    SOLUTION
      func run(value: Int?, ready: Bool) {
          if let count = value, let ready { step() }
      }
    DIFFERENT
  end

  def test_keeps_overflow_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func next(count: Int) -> Int { count &+ 1 }
    SOLUTION
      func next(count: Int) -> Int { count + 1 }
    DIFFERENT
  end

  def test_keeps_private_set_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      private(set) var count = 1
    SOLUTION
      private var count = 1
    DIFFERENT
  end

  def test_keeps_shorthand_closure_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func letters(text: String) -> Bool { text.contains { $0.isLetter } }
    SOLUTION
      func letters(text: String) -> Bool { text.contains { $1.isLetter } }
    DIFFERENT
  end

  def test_keeps_subscripts_apart_from_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let item = items[0]
    SOLUTION
      let item = items(0)
    DIFFERENT
  end

  def test_keeps_the_wildcard_in_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func run(count: Int) {
          _ = count
      }
    SOLUTION
      func run(count: Int) {
          total = count
      }
    DIFFERENT
  end

  def test_keeps_the_wildcard_in_closures
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let one = { _ in 1 }
    SOLUTION
      let one = { item in 1 }
    DIFFERENT
  end

  def test_keeps_the_wildcard_in_loops
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func run(count: Int) {
          for _ in 0..<count {}
      }
    SOLUTION
      func run(count: Int) {
          for item in 0..<count {}
      }
    DIFFERENT
  end

  def test_keeps_try_kinds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let value = try? load()
    SOLUTION
      let value = try! load()
    DIFFERENT
  end
end
