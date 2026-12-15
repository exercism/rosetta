require "test_helper"

class GleamRepresentationRulesTest < RosettaTest
  track "gleam"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      pub fn double( {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn double(number: Int) -> Int {
        number * 2 // twice
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Doubles a number
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SAME
  end

  def test_drops_module_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      //// Maths helpers

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      pub fn greeting() -> String {
        "a\nb"
      }
    SOLUTION
      pub fn greeting() -> String {
        "a
      b"
      }
    SAME
  end

  def test_ignores_extra_spaces_in_case_clauses
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn score(color: Color) -> Int {
        case color {
          Black -> 0
          _ -> 1
        }
      }
    SOLUTION
      pub fn score(color: Color) -> Int {
        case color {
          Black  ->  0
          _  ->  1
        }
      }
    SAME
  end

  def test_ignores_line_breaks
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn pair() -> List(Int) {
        [1, 2]
      }
    SOLUTION
      pub fn pair() -> List(Int) {
        [
          1,
          2
        ]
      }
    SAME
  end

  def test_ignores_trailing_commas_in_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn add(left: Int, right: Int,) -> Int {
        left + right
      }
    SOLUTION
      pub fn add(left: Int, right: Int) -> Int {
        left + right
      }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn pair() -> List(Int) {
        [1, 2,]
      }
    SOLUTION
      pub fn pair() -> List(Int) {
        [1, 2]
      }
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      pub fn letter() -> String {
        "A"
      }
    SOLUTION
      pub fn letter() -> String {
        "\u{41}"
      }
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "src/car.gleam" => <<~CAR, "src/shop.gleam" => <<~SHOP }
      pub fn wheels() -> Int {
        4
      }
    CAR
      pub fn total(items: List(Int)) -> Int {
        list.length(items)
      }
    SHOP
    same = { "src/basket.gleam" => <<~BASKET, "src/vehicle.gleam" => <<~VEHICLE }
      pub fn total(items: List(Int)) -> Int {
        list.length(items)
      }
    BASKET
      pub fn wheels() -> Int {
        4
      }
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_let_apart_from_let_assert
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn first(items: List(Int)) -> Int {
        let [head] = items
        head
      }
    SOLUTION
      pub fn first(items: List(Int)) -> Int {
        let assert [head] = items
        head
      }
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn next(number: Int) -> Int {
        number + 1
      }
    SOLUTION
      pub fn next(number: Int) -> Int {
        number - 1
      }
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn greeting() -> String {
        "hello"
      }
    SOLUTION
      pub fn greeting() -> String {
        "goodbye"
      }
    DIFFERENT
  end

  def test_writes_label_shorthands_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn make(age: Int) -> Person {
        Person(name: "Ada", age: age)
      }
    SOLUTION
      pub fn make(age: Int) -> Person {
        Person(name: "Ada", age:)
      }
    SAME
  end

  def test_writes_label_shorthands_in_patterns_in_full
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn size(circle: Shape) -> Float {
        let Circle(radius: radius) = circle
        radius
      }
    SOLUTION
      pub fn size(circle: Shape) -> Float {
        let Circle(radius:) = circle
        radius
      }
    SAME
  end
end
