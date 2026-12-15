require "test_helper"

class CSharpSnippetRulesTest < RosettaTest
  track "csharp"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          public static int One() => 1;

          // The next number

          public static int Two() => 2;
      }
    SOLUTION
      public static class Maths
      {
          public static int One() => 1;

          public static int Two() => 2;
      }
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Links
      {
          public static string Home() => "http://example.com";
      }
    SOLUTION
      public static class Links
      {
          public static string Home() => "http://example.com";
      }
    SNIPPET
  end

  def test_keeps_using_directives_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using System;

      namespace Shop;

      using System.Linq;

      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SOLUTION
      namespace Shop;

      using System.Linq;

      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SNIPPET
  end

  def test_keeps_using_statements_below_the_top
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Files
      {
          public static string Read(string path)
          {
              using var reader = new StreamReader(path);
              return reader.ReadToEnd();
          }
      }
    SOLUTION
      public static class Files
      {
          public static string Read(string path)
          {
              using var reader = new StreamReader(path);
              return reader.ReadToEnd();
          }
      }
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          /* Adds
             two numbers */
          public static int Add(int left, int right) => left + right;
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right) => left + right;
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          public static int Add(int left, int right) => left + right; // Adds two numbers
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right) => left + right;
      }
    SNIPPET
  end

  def test_removes_comments_in_the_middle_of_a_line
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          public static int Add(int left, int right) => left /* plus */ + right;
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right) => left  + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          // Adds two numbers
          public static int Add(int left, int right) => left + right;
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right) => left + right;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      public static class Maths
      {
          /// <summary>Adds two numbers</summary>
          public static int Add(int left, int right) => left + right;
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right) => left + right;
      }
    SNIPPET
  end

  def test_skips_using_aliases_and_statics
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using Point = (int Row, int Column);
      using static System.Math;

      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SOLUTION
      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SNIPPET
  end

  def test_skips_using
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using System;
      using System.Linq;

      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SOLUTION
      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }


    SOLUTION
      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SNIPPET
  end

  def test_removes_docs_comments_and_using_from_a_maths_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using System;
      using System.Linq;

      /// <summary>Doubles numbers.</summary>
      public static class Maths
      {
          // Doubles one number
          public static int Double(int number)
          {
              return number * 2; // Twice
          }
      }
    SOLUTION
      public static class Maths
      {
          public static int Double(int number)
          {
              return number * 2;
          }
      }
    SNIPPET
  end

  def test_removes_using_comments_and_blank_lines_from_a_till_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using System;
      using static System.Math;


      namespace Shop;

      /* Sums prices */
      public static class Till
      {
          public static int Total(int[] prices) => prices.Sum();


          public static string Receipt() => "// receipt";
      }
    SOLUTION
      namespace Shop;

      public static class Till
      {
          public static int Total(int[] prices) => prices.Sum();

          public static string Receipt() => "// receipt";
      }
    SNIPPET
  end

  def test_removes_using_comments_and_docs_from_a_car_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      using System;
      using Money = System.Decimal;

      namespace Garage
      {
          // Cars
          public class Car
          {
              public int Wheels = 4; /* usually */

              /// <summary>Honks.</summary>
              public string Honk() => "beep";
          }
      }
    SOLUTION
      namespace Garage
      {
          public class Car
          {
              public int Wheels = 4;

              public string Honk() => "beep";
          }
      }
    SNIPPET
  end
end
