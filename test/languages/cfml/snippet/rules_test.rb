require "test_helper"

class CFMLSnippetRulesTest < RosettaTest
  track "cfml"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function link() {
          return "http://example.com";
      }
    SOLUTION
      function link() {
          return "http://example.com";
      }
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function area(radius) {
          return radius * radius * 3;
      }

      import com.example.Shape;
    SOLUTION
      function area(radius) {
          return radius * radius * 3;
      }

      import com.example.Shape;
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      function double(number) {
          return number * 2; // the answer
      }
    SOLUTION
      function double(number) {
          return number * 2;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Doubles a number
      function double(number) {
          /* The answer */
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return number * 2;
      }
    SNIPPET
  end

  def test_removes_tag_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <!--- Doubles a number --->
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return number * 2;
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import com.example.Shape;
      import com.example.Circle;

      function area(radius) {
          return radius * radius * 3;
      }
    SOLUTION
      function area(radius) {
          return radius * radius * 3;
      }
    SNIPPET
  end

  def test_leap_year_with_imports_and_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      <!--- Leap years --->
      import com.example.Years;
      import com.example.Dates;

      /* Divisible by 4,
         except centuries */



      function isLeapYear(year) {
          // the rule
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); // done
      }
    SOLUTION
      function isLeapYear(year) {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }
    SNIPPET
  end

  def test_link_with_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Builds a link
      function link(path) {
          var base = "http://example.com"; // not a comment inside the string
          /* the pieces */
          return base & "/" & path;
      }

      function note() {
          return "// not a comment";
      }

      import com.example.Links;
    SOLUTION
      function link(path) {
          var base = "http://example.com";
          return base & "/" & path;
      }

      function note() {
          return "// not a comment";
      }

      import com.example.Links;
    SNIPPET
  end

  def test_shapes_with_imports_and_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET


      import com.example.Shape;

      <!--- Area of a circle --->
      function area(radius) {
          return radius * radius * 3; // roughly
      }


      // Perimeter
      function perimeter(radius) {
          return 2 * radius * 3;
      }


    SOLUTION
      function area(radius) {
          return radius * radius * 3;
      }

      function perimeter(radius) {
          return 2 * radius * 3;
      }
    SNIPPET
  end
end
