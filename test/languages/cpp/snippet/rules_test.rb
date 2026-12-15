require "test_helper"

class CppSnippetRulesTest < RosettaTest
  track "cpp"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) {



          return left + right;
      }
    SOLUTION
      int add(int left, int right) {

          return left + right;
      }
    SNIPPET
  end

  def test_keeps_an_empty_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include "list_ops.h"

      namespace list_ops {

      }  // namespace list_ops
    SOLUTION
      namespace list_ops {

      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      std::string link = "# home // http://exercism.org /* top */";
    SOLUTION
      std::string link = "# home // http://exercism.org /* top */";
    SNIPPET
  end

  def test_keeps_includes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) { return left + right; }
      #include <string>
      std::string name = "add";
    SOLUTION
      int add(int left, int right) { return left + right; }
      #include <string>
      std::string name = "add";
    SNIPPET
  end

  def test_keeps_using_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) { return left + right; }
      using namespace std;
      string name = "add";
    SOLUTION
      int add(int left, int right) { return left + right; }
      using namespace std;
      string name = "add";
    SNIPPET
  end

  def test_keeps_using_in_classes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Car : public Vehicle {
          using Vehicle::Vehicle;
      };
    SOLUTION
      class Car : public Vehicle {
          using Vehicle::Vehicle;
      };
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      int add(int left, int right) {
          /*
           * The sum
           */
          return left + right;
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) {
          return left + right;  // The sum
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      int add(int left, int right) {
          // The sum
          return left + right;
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include <string>
      #include "greeting.h"

      std::string greet(std::string name) { return "Hello, " + name; }
    SOLUTION
      std::string greet(std::string name) { return "Hello, " + name; }
    SNIPPET
  end

  def test_skips_namespace_after_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include <string>
      using namespace std;

      namespace greeting {
      string greet(string name) { return "Hello, " + name; }
      }
    SOLUTION
      string greet(string name) { return "Hello, " + name; }
    SNIPPET
  end

  def test_skips_namespace_header_and_closing_brace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include "leap.h"

      namespace leap {

      bool is_leap_year(int year) { return year % 4 == 0; }

      }  // namespace leap
    SOLUTION
      bool is_leap_year(int year) { return year % 4 == 0; }
    SNIPPET
  end

  def test_skips_pragmas
    solution = { "solution.h" => <<~SOLUTION }
      #pragma once

      int add(int left, int right);
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      int add(int left, int right);
    SNIPPET
  end

  def test_skips_using_namespace_inside_a_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      namespace leap {
      using namespace std;
      bool is_leap_year(int year) { return year % 4 == 0; }
      }
    SOLUTION
      bool is_leap_year(int year) { return year % 4 == 0; }
    SNIPPET
  end

  def test_skips_using_namespace
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using namespace std;

      string greet(string name) { return "Hello, " + name; }
    SOLUTION
      string greet(string name) { return "Hello, " + name; }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      int add(int left, int right) { return left + right; }


    SOLUTION
      int add(int left, int right) { return left + right; }
    SNIPPET
  end

  def test_combines_leap_year_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Leap years follow the Gregorian calendar.
      #include <iostream>
      #include <string>

      using namespace std;

      namespace leap {

      /* Returns true for a leap year. */
      bool is_leap_year(int year) {
          // Every fourth year, except centuries not divisible by 400
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); // done
      }

      }  // namespace leap
    SOLUTION
      bool is_leap_year(int year) {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }
    SNIPPET
  end

  def test_combines_class_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #pragma once
      #include <string>
      #include <vector>

      // Reverses a word.
      class Reverser {
       public:
          /* Builds the reversed copy. */
          std::string reverse(const std::string& word) const {
              return std::string(word.rbegin(), word.rend());


          }
      };
    SOLUTION
      class Reverser {
       public:
          std::string reverse(const std::string& word) const {
              return std::string(word.rbegin(), word.rend());

          }
      };
    SNIPPET
  end

  def test_combines_header_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #ifndef BOB_H
      #define BOB_H

      #include <string>

      namespace bob {

      // Bob's replies.
      std::string hey(const std::string& remark);

      }  // namespace bob

      #endif  // BOB_H
    SOLUTION
      #ifndef BOB_H
      #define BOB_H

      #include <string>

      namespace bob {

      std::string hey(const std::string& remark);

      }

      #endif
    SNIPPET
  end
end
