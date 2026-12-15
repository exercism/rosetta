require "test_helper"

class CRepresentationRulesTest < RosettaTest
  track "c"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      int run( {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      int add(int left, int right) {
          return left + right; /* the sum */
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      #include <stdio.h>
      #include "leap.h"

      int add(int left, int right) {
          return left + right;
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SAME
  end

  def test_ignores_brackets_after_sizeof
    assert_same_representation <<~SOLUTION, <<~SAME
      unsigned long size(int number) {
          return sizeof(number);
      }
    SOLUTION
      unsigned long size(int number) {
          return sizeof number;
      }
    SAME
  end

  def test_ignores_brackets_around_assignment_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      int run(int count, int limit) {
          while ((count = limit)) count--;
          return count;
      }
    SOLUTION
      int run(int count, int limit) {
          while (count = limit) count--;
          return count;
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      int check(int year, int leap) {
          return (year % 4 == 0) && (leap);
      }
    SOLUTION
      int check(int year, int leap) {
          return year % 4 == 0 && leap;
      }
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      int add(int left, int right) {
          return left + right;
      }
    SOLUTION
      int add(int left,int right)
      {

        return left+right;

      }
    SAME
  end

  def test_ignores_trailing_commas_in_enums
    assert_same_representation <<~SOLUTION, <<~SAME
      enum colour { RED, GREEN };
    SOLUTION
      enum colour { RED, GREEN, };
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      int numbers[] = {1, 2};
    SOLUTION
      int numbers[] = {1, 2,};
    SAME
  end

  def test_joins_header_and_source
    solution = { "leap.c" => <<~LEAP, "leap.h" => <<~LEAP_2 }
      #include "leap.h"
      bool leap_year(int year) { return year % 4 == 0; }
    LEAP
      #ifndef LEAP_H
      #define LEAP_H
      #include <stdbool.h>
      bool leap_year(int year);
      #endif
    LEAP_2
    same = { "leap.c" => <<~LEAP, "leap.h" => <<~LEAP_2 }
      #include "leap.h"
      bool leap_year(int y) { return y % 4 == 0; }
    LEAP
      #ifndef LEAP_H
      #define LEAP_H
      #include <stdbool.h>
      bool leap_year(int y);
      #endif
    LEAP_2
    assert_same_representation solution, same
  end

  def test_keeps_an_else_with_its_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int pick(int flag) {
          if (flag) { return 1; } else { return 2; }
      }
    SOLUTION
      int pick(int flag) {
          if (flag) { return 1; } { return 2; }
      }
    DIFFERENT
  end

  def test_keeps_arrows_apart_from_dots
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int read(int *pointer) {
          return pointer->value;
      }
    SOLUTION
      int read(int *pointer) {
          return pointer.value;
      }
    DIFFERENT
  end

  def test_keeps_braces_after_else
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int pick(int flag) {
          if (flag) { return 1; } else { return 2; }
      }
    SOLUTION
      int pick(int flag) {
          if (flag) { return 1; } else return 2;
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int twice(int left, int right) {
          return (left + right) * 2;
      }
    SOLUTION
      int twice(int left, int right) {
          return left + right * 2;
      }
    DIFFERENT
  end

  def test_keeps_comma_brackets_in_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int run(int left, int right) {
          return total((left, right), 1);
      }
    SOLUTION
      int run(int left, int right) {
          return total(left, right, 1);
      }
    DIFFERENT
  end

  def test_keeps_empty_and_void_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int run();
    SOLUTION
      int run(void);
    DIFFERENT
  end

  def test_keeps_ifdef_apart_from_ifndef
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #ifdef DEBUG
      int level;
      #endif
    SOLUTION
      #ifndef DEBUG
      int level;
      #endif
    DIFFERENT
  end

  def test_keeps_include_guards
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #ifndef ADD_H
      #define ADD_H
      int add(int left, int right);
      #endif
    SOLUTION
      int add(int left, int right);
    DIFFERENT
  end

  def test_keeps_initialisers_with_their_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int first = 1, second;
    SOLUTION
      int first, second = 1;
    DIFFERENT
  end

  def test_keeps_macro_spacing
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      #define SQUARE(n) ((n) * (n))
    SOLUTION
      #define SQUARE(n) ((n)*(n))
    DIFFERENT
  end

  def test_keeps_one_declaration_apart_from_two
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int first, second;
    SOLUTION
      int first; int second;
    DIFFERENT
  end

  def test_keeps_struct_apart_from_union
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      struct data { int value; };
    SOLUTION
      union data { int value; };
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_in_place
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int run(int count) {
          for (;; count++) {}
          return count;
      }
    SOLUTION
      int run(int count) {
          for (count++;;) {}
          return count;
      }
    DIFFERENT
  end
end
