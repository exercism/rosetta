require "test_helper"

class BallerinaSnippetRulesTest < RosettaTest
  track "ballerina"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function link() returns string {
          return "http://example.com";
      }
    SOLUTION
      function link() returns string {
          return "http://example.com";
      }
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function one() returns int {
          return 1;
      }

      import ballerina/io;

      public function main() {
          io:println(one());
      }
    SOLUTION
      function one() returns int {
          return 1;
      }

      import ballerina/io;

      public function main() {
          io:println(one());
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function add(int left, int right) returns int {
          return left + right; // the sum
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      function add(int left, int right) returns int {
          // the sum
          return left + right;
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers.
      #
      # + left - the first number
      # + right - the second number
      # + return - the sum
      function add(int left, int right) returns int {
          return left + right;
      }
    SOLUTION
      function add(int left, int right) returns int {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import ballerina/io;
      import ballerina/lang.'int as ints;

      public function main() {
          io:println(1);
      }
    SOLUTION
      public function main() {
          io:println(1);
      }
    SNIPPET
  end

  def test_leap_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import ballerina/io;
      import ballerina/lang.'int as ints;

      # Says if a year is a leap year.
      #
      # + year - the year to check
      # + return - true for a leap year
      public function isLeap(int year) returns boolean {
          // Every fourth year, except centuries
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); // the rule
      }



      public function main() {
          io:println(isLeap(2000)); // prints "true"
      }
    SOLUTION
      public function isLeap(int year) returns boolean {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }

      public function main() {
          io:println(isLeap(2000));
      }
    SNIPPET
  end

  def test_greeting_with_docs_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // A greeting

      import ballerina/io;

      function greet(string name) returns string {
          string url = "http://example.com/" + name; // not a comment: //
          return string `Hello, ${name}! ${url}`;
      }

      import ballerina/lang.'string as strings;

      public function main() {
          io:println(greet("Alice"));
      }
    SOLUTION
      function greet(string name) returns string {
          string url = "http://example.com/" + name;
          return string `Hello, ${name}! ${url}`;
      }

      import ballerina/lang.'string as strings;

      public function main() {
          io:println(greet("Alice"));
      }
    SNIPPET
  end
end
