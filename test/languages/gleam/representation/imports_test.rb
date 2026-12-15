require "test_helper"

class GleamRepresentationImportsTest < RosettaTest
  track "gleam"

  def test_drops_imports_with_unqualified_names
    assert_same_representation <<~SOLUTION, <<~SAME
      import gleam/list.{map, filter}

      pub fn double(number: Int) -> Int {
        number * 2
      }
    SOLUTION
      pub fn double(number: Int) -> Int {
        number * 2
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import gleam/list
      import gleam/string

      pub fn count(items: List(Int)) -> Int {
        list.length(items)
      }
    SOLUTION
      pub fn count(items: List(Int)) -> Int {
        list.length(items)
      }
    SAME
  end

  def test_ignores_the_name_of_a_module_alias
    assert_same_representation <<~SOLUTION, <<~SAME
      import gleam/list as l

      pub fn count(items: List(Int)) -> Int {
        l.length(items)
      }
    SOLUTION
      import gleam/list as items_list

      pub fn count(items: List(Int)) -> Int {
        items_list.length(items)
      }
    SAME
  end

  def test_keeps_modules_with_the_same_alias_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      import gleam/list as l

      pub fn count(items: List(Int)) -> Int {
        l.length(items)
      }
    SOLUTION
      import gleam/string as l

      pub fn count(items: List(Int)) -> Int {
        l.length(items)
      }
    DIFFERENT
  end

  def test_keeps_the_module_an_import_brings_in
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      import gleam/list

      pub fn count(items: List(Int)) -> Int {
        list.length(items)
      }
    SOLUTION
      import gleam/string

      pub fn count(items: List(Int)) -> Int {
        string.length(items)
      }
    DIFFERENT
  end

  def test_treats_a_function_alias_as_the_function
    assert_same_representation <<~SOLUTION, <<~SAME
      import gleam/int.{to_string as show}

      pub fn label(number: Int) -> String {
        show(number)
      }
    SOLUTION
      import gleam/int.{to_string}

      pub fn label(number: Int) -> String {
        to_string(number)
      }
    SAME
  end

  def test_treats_a_module_alias_as_the_module
    assert_same_representation <<~SOLUTION, <<~SAME
      import gleam/list as l

      pub fn count(items: List(Int)) -> Int {
        l.length(items)
      }
    SOLUTION
      import gleam/list

      pub fn count(items: List(Int)) -> Int {
        list.length(items)
      }
    SAME
  end
end
