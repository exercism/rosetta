require "test_helper"

class RustRepresentationRulesTest < RosettaTest
  track "rust"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      fn add( {
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Adds
      two numbers. */
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SOLUTION
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers.
      fn add(left: u32, right: u32) -> u32 {
          left + right // the sum
      }
    SOLUTION
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// Adds two numbers.
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SOLUTION
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_extern_crate
    assert_same_representation <<~SOLUTION, <<~SAME
      extern crate regex;

      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SOLUTION
      fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SAME
  end

  def test_drops_grouped_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use std::collections::{HashMap, HashSet};

      fn empty() -> HashMap<u8, HashSet<u8>> {
          HashMap::new()
      }
    SOLUTION
      fn empty() -> HashMap<u8, HashSet<u8>> {
          HashMap::new()
      }
    SAME
  end

  def test_drops_pub_crate_use
    assert_same_representation <<~SOLUTION, <<~SAME
      pub(crate) use std::fmt::Display;

      fn show(item: impl Display) -> String {
          item.to_string()
      }
    SOLUTION
      fn show(item: impl Display) -> String {
          item.to_string()
      }
    SAME
  end

  def test_drops_pub_use
    assert_same_representation <<~SOLUTION, <<~SAME
      pub use std::fmt::Display;

      fn show(item: impl Display) -> String {
          item.to_string()
      }
    SOLUTION
      fn show(item: impl Display) -> String {
          item.to_string()
      }
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use std::collections::HashMap;

      fn empty() -> HashMap<u8, u8> {
          HashMap::new()
      }
    SOLUTION
      fn empty() -> HashMap<u8, u8> {
          HashMap::new()
      }
    SAME
  end

  def test_has_no_source_files
    solution = { "Cargo.toml" => <<~CARGO }
      [package]
      name = "vehicle"
    CARGO
    assert_unrepresentable solution, "no_source_files"
  end

  def test_ignores_files_in_other_formats
    solution = { "Cargo.toml" => <<~CARGO, "src/lib.rs" => <<~LIB }
      [package]
      name = "vehicle"
    CARGO
      pub fn wheels() -> u32 {
          4
      }
    LIB
    assert_same_representation solution, <<~SAME
      pub fn wheels() -> u32 {
          4
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      fn add(left:u32,right:u32)->u32{left+right}
    SOLUTION
      fn add(
          left: u32,

          right: u32,
      ) -> u32 {
          left + right
      }
    SAME
  end

  def test_ignores_windows_line_endings
    assert_same_representation "fn show() -> &'static str {\r\n    \"one\r\n two\"\r\n}\r\n", <<~SAME
      fn show() -> &'static str {
          "one
       two"
      }
    SAME
  end
end
