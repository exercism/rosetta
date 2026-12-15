require "test_helper"

class DSnippetRulesTest < RosettaTest
  track "d"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right)
      {



          return left + right;
      }
    SOLUTION
      int add(int left, int right)
      {

          return left + right;
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      string link = "# home // http://exercism.org /* top */";
    SOLUTION
      string link = "# home // http://exercism.org /* top */";
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right) { return left + right; }
      import std.stdio;
      void show() { writeln(add(1, 2)); }
    SOLUTION
      int add(int left, int right) { return left + right; }
      import std.stdio;
      void show() { writeln(add(1, 2)); }
    SNIPPET
  end

  def test_keeps_imports_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      void show()
      {
          import std.stdio;
          writeln("Hello");
      }
    SOLUTION
      void show()
      {
          import std.stdio;
          writeln("Hello");
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Adds two numbers */
      int add(int left, int right)
      {
          /*
           * The sum
           */
          return left + right;
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      int add(int left, int right)
      {
          return left + right; // The sum
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      int add(int left, int right)
      {
          // The sum
          return left + right;
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Adds two numbers
      int add(int left, int right)
      {
          return left + right;
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_nested_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /+ Adds /+ two +/ numbers +/
      int add(int left, int right)
      {
          return left + right;
      }
    SOLUTION
      int add(int left, int right)
      {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import std.algorithm : map;
      import std.range;

      int[] doubled(int[] items)
      {
          return items.map!(item => item * 2).array;
      }
    SOLUTION
      int[] doubled(int[] items)
      {
          return items.map!(item => item * 2).array;
      }
    SNIPPET
  end

  def test_skips_module_header_and_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module leap;

      import std.algorithm : any;
      import std.range;

      bool isLeap(int year)
      {
          return year % 4 == 0;
      }
    SOLUTION
      bool isLeap(int year)
      {
          return year % 4 == 0;
      }
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module leap;

      bool isLeap(int year)
      {
          return year % 4 == 0;
      }
    SOLUTION
      bool isLeap(int year)
      {
          return year % 4 == 0;
      }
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
      module leap;

      import std.stdio;

      /// Returns true for a leap year.
      bool isLeapYear(int year)
      {
          // Every fourth year, except centuries not divisible by 400
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); // done
      }
    SOLUTION
      bool isLeapYear(int year)
      {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }
    SNIPPET
  end

  def test_combines_two_fer_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module twofer;

      import std.format : format;
      import std.string;

      /* Builds the sentence. */
      string twoFer(string name = "you")
      {
          /+ Nested /+ comments +/ are fine +/
          return format("One for %s, one for me.", name);


      }
    SOLUTION
      string twoFer(string name = "you")
      {
          return format("One for %s, one for me.", name);

      }
    SNIPPET
  end

  def test_combines_struct_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module counter;

      /**
       * Counts things.
       */
      struct Counter
      {
          int total; // so far

          // Adds one.
          void add()
          {
              import std.stdio;
              total++;
          }
      }
    SOLUTION
      struct Counter
      {
          int total;

          void add()
          {
              import std.stdio;
              total++;
          }
      }
    SNIPPET
  end
end
