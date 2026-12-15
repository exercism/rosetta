require "test_helper"

class GleamSnippetRulesTest < RosettaTest
  track "gleam"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn website() -> String {
        "https://exercism.org"
      }
    SOLUTION
      pub fn website() -> String {
        "https://exercism.org"
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn double(number: Int) -> Int {
        number * 2 // twice
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn double(number: Int) -> Int {
        // twice
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Doubles a number
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Doubles a number
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_removes_module_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //// Maths helpers

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_skips_imports_with_aliases
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import gleam/list as l

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_skips_imports_with_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import gleam/dict.{type Dict}

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_skips_imports_with_unqualified_names
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import gleam/list.{map, filter}

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import gleam/list
      import gleam/string

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SNIPPET
  end

  def test_skips_imports_and_removes_comments_around_a_type_and_function
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //// A bank account.

      import gleam/int
      import gleam/list.{map}

      /// Tracks one account.
      pub type Account {
        // The balance
        Account(balance: Int)
      }

      // How far two balances are apart
      pub fn distance(account: Account, other: Int) -> Int {
        int.absolute_value(account.balance - other) // absolute
      }
    SOLUTION
      pub type Account {
        Account(balance: Int)
      }

      pub fn distance(account: Account, other: Int) -> Int {
        int.absolute_value(account.balance - other)
      }
    SNIPPET
  end

  def test_removes_comments_and_skips_an_import_above_constants_and_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets people
      import gleam/string

      pub const note = "see // not a comment"

      /// Says hello.
      pub fn greet(name: String) -> String {
        // say hello
        "Hello, " <> name <> "!" // done
      }

      pub fn shout(name: String) -> String {
        string.uppercase(greet(name))
      }
    SOLUTION
      pub const note = "see // not a comment"

      pub fn greet(name: String) -> String {
        "Hello, " <> name <> "!"
      }

      pub fn shout(name: String) -> String {
        string.uppercase(greet(name))
      }
    SNIPPET
  end

  def test_skips_imports_with_aliases_and_removes_doc_and_module_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //// Doubling numbers.

      import gleam/list as l
      import gleam/int.{to_string as show}

      /// Doubles every number.
      pub fn doubled(numbers: List(Int)) -> List(Int) {
        // multiply each one
        l.map(numbers, fn(number) { number * 2 })
      }
    SOLUTION
      pub fn doubled(numbers: List(Int)) -> List(Int) {
        l.map(numbers, fn(number) { number * 2 })
      }
    SNIPPET
  end
end
