require "test_helper"

class CppRepresentationFilesTest < RosettaTest
  track "cpp"

  def test_drops_includes_inside_an_include_guard
    solution = { "solution.h" => <<~SOLUTION }
      #ifndef ADD_H
      #define ADD_H
      #include <string>
      int add(int left, int right);
      #endif
    SOLUTION
    same = { "same.h" => <<~SAME }
      int add(int left, int right);
    SAME
    assert_same_representation solution, same
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      #include <string>
      #include "greeting.h"
      std::string greet(std::string name) { return name; }
    SOLUTION
      std::string greet(std::string name) { return name; }
    SAME
  end

  def test_drops_pragma_once
    solution = { "solution.h" => <<~SOLUTION }
      #pragma once
      int add(int left, int right);
    SOLUTION
    same = { "same.h" => <<~SAME }
      int add(int left, int right);
    SAME
    assert_same_representation solution, same
  end

  def test_drops_using_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      using std::string;
      string greet(string name) { return name; }
    SOLUTION
      string greet(string name) { return name; }
    SAME
  end

  def test_drops_using_namespace_in_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      string greet(string name) {
          using namespace std;
          return name;
      }
    SOLUTION
      string greet(string name) {
          return name;
      }
    SAME
  end

  def test_drops_using_namespace_in_namespaces
    assert_same_representation <<~SOLUTION, <<~SAME
      namespace greeting {
      using namespace std;
      string greet(string name) { return name; }
      }
    SOLUTION
      namespace greeting {
      string greet(string name) { return name; }
      }
    SAME
  end

  def test_drops_using_namespace
    assert_same_representation <<~SOLUTION, <<~SAME
      using namespace std;
      string greet(string name) { return name; }
    SOLUTION
      string greet(string name) { return name; }
    SAME
  end

  def test_handles_an_empty_file
    assert_representation <<~SOLUTION.chomp, <<~REPRESENTATION

    SOLUTION
      (translation_unit)
    REPRESENTATION
  end

  def test_ignores_include_guards
    solution = { "solution.h" => <<~SOLUTION }
      #ifndef ADD_H
      #define ADD_H
      int add(int left, int right);
      #endif
    SOLUTION
    same = { "same.h" => <<~SAME }
      #pragma once
      int add(int left, int right);
    SAME
    assert_same_representation solution, same
  end

  def test_joins_files_in_any_order
    solution = { "a.cpp" => <<~A, "b.cpp" => <<~B }
      int add(int left, int right) { return left + right; }
    A
      int total() { return add(1, 2); }
    B
    same = { "first.cpp" => <<~FIRST, "second.cpp" => <<~SECOND }
      int total() { return add(1, 2); }
    FIRST
      int add(int left, int right) { return left + right; }
    SECOND
    assert_same_representation solution, same
  end

  def test_joins_header_and_source
    solution = { "leap.cpp" => <<~LEAP, "leap.h" => <<~LEAP_2 }
      #include "leap.h"
      namespace leap {
      bool is_leap_year(int year) { return year % 4 == 0; }
      }
    LEAP
      #pragma once
      namespace leap {
      bool is_leap_year(int year);
      }
    LEAP_2
    same = { "leap.cpp" => <<~LEAP, "leap.h" => <<~LEAP_2 }
      #include "leap.h"
      namespace years {
      bool is_leap_year(int y) { return y % 4 == 0; }
      }
    LEAP
      #pragma once
      namespace years {
      bool is_leap_year(int y);
      }
    LEAP_2
    assert_same_representation solution, same
  end

  def test_keeps_code_after_a_guard
    solution = { "solution.h" => <<~SOLUTION }
      #ifndef ADD_H
      #define ADD_H
      int add(int left, int right);
      #endif
      int total = 0;
    SOLUTION
    different = { "different.h" => <<~DIFFERENT }
      int add(int left, int right);
      int total = 0;
    DIFFERENT
    refute_same_representation solution, different
  end

  def test_keeps_defines
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #define LIMIT 3
      bool full(int count) { return count == LIMIT; }
    SOLUTION
      bool full(int count) { return count == 3; }
    DIFFERENT
  end

  def test_keeps_guards_with_different_names
    solution = { "solution.h" => <<~SOLUTION }
      #ifndef ADD_H
      #define SUM_H
      int add(int left, int right);
      #endif
    SOLUTION
    different = { "different.h" => <<~DIFFERENT }
      int add(int left, int right);
    DIFFERENT
    refute_same_representation solution, different
  end

  def test_keeps_if_defined_guards_apart
    solution = { "solution.h" => <<~SOLUTION }
      #if !defined(ADD_H)
      #define ADD_H
      int add(int left, int right);
      #endif
    SOLUTION
    different = { "different.h" => <<~DIFFERENT }
      #ifndef ADD_H
      #define ADD_H
      int add(int left, int right);
      #endif
    DIFFERENT
    refute_same_representation solution, different
  end
end
