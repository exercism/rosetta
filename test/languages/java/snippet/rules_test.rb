require "test_helper"

class JavaSnippetRulesTest < RosettaTest
  track "java"

  def test_keeps_a_class_with_nothing_inside
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          // To do
      }
    SOLUTION
      class Counter {
      }
    SNIPPET
  end

  def test_keeps_block_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Link {
          String pattern() {
              return "/* all */";
          }
      }
    SOLUTION
      String pattern() {
          return "/* all */";
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Link {
          String url() {
              return "http://example.com";
          }
      }
    SOLUTION
      String url() {
          return "http://example.com";
      }
    SNIPPET
  end

  def test_keeps_headers_of_a_class_and_a_record
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          int count;
      }

      record Total(int sum) {
      }
    SOLUTION
      class Counter {
          int count;
      }

      record Total(int sum) {
      }
    SNIPPET
  end

  def test_keeps_headers_of_an_interface_and_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      interface Shape {
          int area();
      }

      class Square {
          int side;
      }
    SOLUTION
      interface Shape {
          int area();
      }

      class Square {
          int side;
      }
    SNIPPET
  end

  def test_keeps_headers_of_several_classes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          int count;
      }

      class Total {
          int sum;
      }
    SOLUTION
      class Counter {
          int count;
      }

      class Total {
          int sum;
      }
    SNIPPET
  end

  def test_keeps_headers_of_types_inside_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Shop {
          enum Color { RED }

          static class Item {
              int price;
          }
      }
    SOLUTION
      enum Color { RED }

      static class Item {
          int price;
      }
    SNIPPET
  end

  def test_keeps_the_header_of_a_record
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public record Point(int x, int y) {
          int sum() { return x + y; }
      }
    SOLUTION
      public record Point(int x, int y) {
          int sum() { return x + y; }
      }
    SNIPPET
  end

  def test_keeps_the_header_of_an_enum
    assert_snippet <<~SOLUTION, <<~SNIPPET
      enum Color {
          RED, GREEN
      }
    SOLUTION
      enum Color {
          RED, GREEN
      }
    SNIPPET
  end

  def test_keeps_the_header_of_an_interface
    assert_snippet <<~SOLUTION, <<~SNIPPET
      interface Shape {
          int area();
      }
    SOLUTION
      interface Shape {
          int area();
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          /* Counts up */
          int next(int count) {
              /*
               * One more
               */
              return count + 1;
          }
      }
    SOLUTION
      int next(int count) {
          return count + 1;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          // Counts up
          int next(int count) {
              return count + 1; // one more
          }
      }
    SOLUTION
      int next(int count) {
          return count + 1;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          /**
           * Counts up.
           * @param count the count so far
           */
          int next(int count) {
              return count + 1;
          }
      }
    SOLUTION
      int next(int count) {
          return count + 1;
      }
    SNIPPET
  end

  def test_shows_the_code_inside_a_class_with_a_long_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @SuppressWarnings("unused")
      public final class Counter<T>
          implements Runnable
      { // The counter

          int count;
      };
    SOLUTION
      int count;
    SNIPPET
  end

  def test_shows_the_code_inside_the_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Counter {
          private int count = 0;

          int next() {
              return ++count;
          }
      }
    SOLUTION
      private int count = 0;

      int next() {
          return ++count;
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import java.util.List;
      import static java.lang.Math.max;

      class Counter {
          List<Integer> counts;
      }
    SOLUTION
      List<Integer> counts;
    SNIPPET
  end

  def test_skips_package
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package counter;

      class Counter {
          int count;
      }
    SOLUTION
      int count;
    SNIPPET
  end

  def test_leap_year
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package leap;

      import java.util.List;

      /** Leap years. */
      @SuppressWarnings("unused")
      public final class Leap<T>
          implements Runnable
      { // The answer

          private int count = 0; /* so far */



          // Is the year a leap year?
          public boolean isLeapYear(int year) {
              return year % 4 == 0;
          }
      };
    SOLUTION
      private int count = 0;

      public boolean isLeapYear(int year) {
          return year % 4 == 0;
      }
    SNIPPET
  end

  def test_lasagna_times
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import java.util.List;
      import java.util.stream.*;

      /**
       * Lasagna cooking times.
       * @author a cook
       */
      public class Lasagna {
          // Minutes in the oven
          int expectedMinutesInOven() {
              return 40; // fixed
          }

          /* Time left */
          int remainingMinutesInOven(int elapsed) {
              return expectedMinutesInOven() - elapsed;
          }

          String url() {
              return "http://example.com"; /* the site */
          }
      }
    SOLUTION
      int expectedMinutesInOven() {
          return 40;
      }

      int remainingMinutesInOven(int elapsed) {
          return expectedMinutesInOven() - elapsed;
      }

      String url() {
          return "http://example.com";
      }
    SNIPPET
  end

  def test_shop_with_inner_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      package shop;

      import java.util.Map;

      // A small shop
      public class Shop {
          enum Color { RED }

          static class Item {
              int price; // in cents
          }

          /** Totals the items. */
          int total(Item item) {
              return item.price;
          }
      }
    SOLUTION
      enum Color { RED }

      static class Item {
          int price;
      }

      int total(Item item) {
          return item.price;
      }
    SNIPPET
  end
end
