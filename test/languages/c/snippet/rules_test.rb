require "test_helper"

class CSnippetRulesTest < RosettaTest
  track "c"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int one = 1;



      int two = 2;
    SOLUTION
      int one = 1;

      int two = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const char *url = "https://exercism.org /* home */";
    SOLUTION
      const char *url = "https://exercism.org /* home */";
    SNIPPET
  end

  def test_keeps_include_guards
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #ifndef ADD_H
      #define ADD_H

      int add(int left, int right);

      #endif
    SOLUTION
      #ifndef ADD_H
      #define ADD_H

      int add(int left, int right);

      #endif
    SNIPPET
  end

  def test_keeps_includes_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int limit = 10;
      #include <stdio.h>

      int show(void) {
          return printf("%d", limit);
      }
    SOLUTION
      int limit = 10;
      #include <stdio.h>

      int show(void) {
          return printf("%d", limit);
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      int add(int left, int right) {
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
          return left + right; // the sum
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
          return left + right;
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_includes_without_a_space
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include<stdio.h>

      int add(int left, int right) {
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
      #include <stdio.h>
      #include "leap.h"

      int add(int left, int right) {
          return left + right;
      }
    SOLUTION
      int add(int left, int right) {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_pragmas
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #pragma once

      int add(int left, int right);
    SOLUTION
      int add(int left, int right);
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      int one = 1;


    SOLUTION
      int one = 1;
    SNIPPET
  end

  def test_combines_leap_year_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Leap years: every fourth year, except centuries
      // that are not divisible by 400.
      #include <stdbool.h>
      #include "leap.h"



      /* Returns true if the year is a leap year. */
      bool leap_year(int year) {
          // Divisible by 4, but not by 100 unless by 400
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); /* done */
      }
    SOLUTION
      bool leap_year(int year) {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }
    SNIPPET
  end

  def test_combines_vowel_counter_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #pragma once
      #include <stddef.h>
      #include <string.h>

      /* The longest word we accept. */
      #define MAX_WORD 32

      // Counts the vowels in a word.
      size_t vowels(const char *word) {
          size_t count = 0;


          for (size_t i = 0; i < strlen(word); i++) { // each letter
              if (strchr("aeiou", word[i])) count++;
          }
          return count;
      }
    SOLUTION
      #define MAX_WORD 32

      size_t vowels(const char *word) {
          size_t count = 0;

          for (size_t i = 0; i < strlen(word); i++) {
              if (strchr("aeiou", word[i])) count++;
          }
          return count;
      }
    SNIPPET
  end

  def test_combines_header_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #ifndef GRAINS_H
      #define GRAINS_H

      #include <stdint.h>

      // The grains on one square.
      uint64_t square(uint8_t index);

      /* The grains on the whole board. */
      uint64_t total(void);

      #endif /* GRAINS_H */
    SOLUTION
      #ifndef GRAINS_H
      #define GRAINS_H

      #include <stdint.h>

      uint64_t square(uint8_t index);

      uint64_t total(void);

      #endif
    SNIPPET
  end
end
