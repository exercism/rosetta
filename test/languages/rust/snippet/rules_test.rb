require "test_helper"

class RustSnippetRulesTest < RosettaTest
  track "rust"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn add(left: i32, right: i32) -> i32 {
          let sum = left + right;

          // the sum

          sum
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          let sum = left + right;

          sum
      }
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn add(left: i32, right: i32) -> i32 {
          let sum = left + right;


          sum
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          let sum = left + right;

          sum
      }
    SNIPPET
  end

  def test_keeps_attributes_of_items
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #[derive(Debug)]
      struct Point {
          x: i32,
      }
    SOLUTION
      #[derive(Debug)]
      struct Point {
          x: i32,
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_raw_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn home() -> &'static str {
          r"// not a comment"
      }
    SOLUTION
      fn home() -> &'static str {
          r"// not a comment"
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn home() -> &'static str {
          "http://example.com"
      }
    SOLUTION
      fn home() -> &'static str {
          "http://example.com"
      }
    SNIPPET
  end

  def test_keeps_use_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use std::fmt;

      fn add(left: i32, right: i32) -> i32 {
          left + right
      }

      use std::collections::HashMap;
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }

      use std::collections::HashMap;
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds
      two numbers. */
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn add(left: i32, right: i32) -> i32 {
          left + right // the sum
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers.
      fn add(left: i32, right: i32) -> i32 {
          // Add them up
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Adds two numbers.
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_inner_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      fn add(left: i32, right: i32) -> i32 {
          //! Adds two numbers.
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_skips_crate_attributes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #![allow(dead_code)]

      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_skips_extern_crate
    assert_snippet <<~SOLUTION, <<~SNIPPET
      extern crate regex;

      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_skips_grouped_use
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use std::collections::{HashMap, HashSet};

      fn empty() -> HashMap<u8, HashSet<u8>> {
          HashMap::new()
      }
    SOLUTION
      fn empty() -> HashMap<u8, HashSet<u8>> {
          HashMap::new()
      }
    SNIPPET
  end

  def test_skips_use
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use std::collections::HashMap;

      fn empty() -> HashMap<u8, u8> {
          HashMap::new()
      }
    SOLUTION
      fn empty() -> HashMap<u8, u8> {
          HashMap::new()
      }
    SNIPPET
  end

  def test_trims_blank_lines_after_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use std::fmt;



      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      fn add(left: i32, right: i32) -> i32 {
          left + right
      }


    SOLUTION
      fn add(left: i32, right: i32) -> i32 {
          left + right
      }
    SNIPPET
  end

  def test_combines_leap_year_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //! Leap years follow the Gregorian calendar.
      #![allow(dead_code)]

      use std::fmt;

      /// Returns true for a leap year.
      pub fn is_leap_year(year: u64) -> bool {
          // Every fourth year, except centuries not divisible by 400
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) // done
      }
    SOLUTION
      pub fn is_leap_year(year: u64) -> bool {
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }
    SNIPPET
  end

  def test_combines_word_count_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      extern crate regex;
      use std::collections::{HashMap, HashSet};

      /* Counts the words. */
      pub fn word_count(text: &str) -> HashMap<String, u32> {
          let mut counts = HashMap::new();


          for word in text.split_whitespace() { // each word
              *counts.entry(word.to_string()).or_insert(0) += 1;
          }
          counts
      }
    SOLUTION
      pub fn word_count(text: &str) -> HashMap<String, u32> {
          let mut counts = HashMap::new();

          for word in text.split_whitespace() {
              *counts.entry(word.to_string()).or_insert(0) += 1;
          }
          counts
      }
    SNIPPET
  end

  def test_combines_struct_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use std::fmt::Display;

      /// A point on the grid.
      #[derive(Debug, PartialEq)]
      pub struct Point {
          /// The horizontal position.
          pub x: i32,
          pub y: i32, // vertical
      }

      // Shows the point.
      impl Display for Point {
          fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
              write!(f, "({}, {})", self.x, self.y)
          }
      }
    SOLUTION
      #[derive(Debug, PartialEq)]
      pub struct Point {
          pub x: i32,
          pub y: i32,
      }

      impl Display for Point {
          fn fmt(&self, f: &mut std::fmt::Formatter) -> std::fmt::Result {
              write!(f, "({}, {})", self.x, self.y)
          }
      }
    SNIPPET
  end
end
