require "test_helper"

class CairoSnippetRulesTest < RosettaTest
  track "cairo"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn link() -> ByteArray {
          "http: // example"
      }
    SOLUTION
      pub fn link() -> ByteArray {
          "http: // example"
      }
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn first() -> u32 {
          1
      }

      use core::num::traits::Pow;

      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SOLUTION
      pub fn first() -> u32 {
          1
      }

      use core::num::traits::Pow;

      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn add(left: u32, right: u32) -> u32 {
          left + right // the sum
      }
    SOLUTION
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      pub fn add(left: u32, right: u32) -> u32 {
          // the sum
          left + right
      }
    SOLUTION
      pub fn add(left: u32, right: u32) -> u32 {
          left + right
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Reverse a string.
      ///
      /// Examples:
      /// - "ab" becomes "ba"
      pub fn reverse(text: ByteArray) -> ByteArray {
          text
      }
    SOLUTION
      pub fn reverse(text: ByteArray) -> ByteArray {
          text
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use core::num::traits::Pow;
      use core::array::ArrayTrait;

      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SOLUTION
      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SNIPPET
  end

  def test_leap_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      use core::array::ArrayTrait;
      use core::num::traits::Pow;

      /// Says if a year is a leap year.
      //! The rule is on the next line
      pub fn is_leap(year: u32) -> bool {
          // Every fourth year, except centuries
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) // the rule
      }



      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SOLUTION
      pub fn is_leap(year: u32) -> bool {
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
      }

      pub fn cube(number: u32) -> u32 {
          number.pow(3)
      }
    SNIPPET
  end

  def test_greeting_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greetings

      pub fn greet() -> ByteArray {
          "Hello // not a comment" // a greeting
      }

      use core::array::ArrayTrait;

      pub fn count(items: Array<u32>) -> u32 {
          items.len() // how many
      }
    SOLUTION
      pub fn greet() -> ByteArray {
          "Hello // not a comment"
      }

      use core::array::ArrayTrait;

      pub fn count(items: Array<u32>) -> u32 {
          items.len()
      }
    SNIPPET
  end
end
