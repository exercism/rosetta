require "test_helper"

class CSharpRepresentationRemovedCodeTest < RosettaTest
  track "csharp"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      public class Maths
      {
          public static int Add(int left, int right
      }
    SOLUTION
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Double(int number)
      {
          /* Twice
             the number */
          return number * 2;
      }
    SOLUTION
      public static int Double(int number)
      {
          return number * 2;
      }
    SAME
  end

  def test_drops_comments_in_the_middle_of_a_line
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Double(int number) => number /* times */ * 2;
    SOLUTION
      public static int Double(int number) => number * 2;
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Double(int number)
      {
          // Twice the number
          return number * 2;
      }
    SOLUTION
      public static int Double(int number)
      {
          return number * 2;
      }
    SAME
  end

  def test_drops_comparisons_with_false_on_the_left
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => false == enabled;
    SOLUTION
      public static bool Check(bool enabled) => !enabled;
    SAME
  end

  def test_drops_comparisons_with_false
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => enabled == false;
    SOLUTION
      public static bool Check(bool enabled) => !enabled;
    SAME
  end

  def test_drops_comparisons_with_true_on_the_left
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => true == enabled;
    SOLUTION
      public static bool Check(bool enabled) => enabled;
    SAME
  end

  def test_drops_comparisons_with_true
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => enabled == true;
    SOLUTION
      public static bool Check(bool enabled) => enabled;
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /// <summary>Twice the number</summary>
      public static int Double(int number) => number * 2;
    SOLUTION
      public static int Double(int number) => number * 2;
    SAME
  end

  def test_drops_not_equals_false
    assert_same_representation <<~SOLUTION, <<~SAME
      public static bool Check(bool enabled) => enabled != false;
    SOLUTION
      public static bool Check(bool enabled) => enabled;
    SAME
  end

  def test_drops_readonly_from_accessors
    assert_same_representation <<~SOLUTION, <<~SAME
      public struct Counter
      {
          private int count;

          public int Current
          {
              readonly get => count;
          }
      }
    SOLUTION
      public struct Counter
      {
          private int count;

          public int Current
          {
              get => count;
          }
      }
    SAME
  end

  def test_drops_readonly_from_fields
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          private readonly int count;
      }
    SOLUTION
      public class Counter
      {
          private int count;
      }
    SAME
  end

  def test_drops_readonly_from_ref_locals
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          private int count;

          public void Show()
          {
              ref readonly int current = ref count;
          }
      }
    SOLUTION
      public class Counter
      {
          private int count;

          public void Show()
          {
              ref int current = ref count;
          }
      }
    SAME
  end

  def test_drops_readonly_from_ref_returns
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          private int count;

          public ref readonly int Get() => ref count;
      }
    SOLUTION
      public class Counter
      {
          private int count;

          public ref int Get() => ref count;
      }
    SAME
  end

  def test_drops_readonly_from_struct_members
    assert_same_representation <<~SOLUTION, <<~SAME
      public struct Counter
      {
          private int count;

          public readonly int Get() => count;
      }
    SOLUTION
      public struct Counter
      {
          private int count;

          public int Get() => count;
      }
    SAME
  end

  def test_drops_readonly_from_struct_properties
    assert_same_representation <<~SOLUTION, <<~SAME
      public struct Counter
      {
          private int count;

          public readonly int Current { get => count; }
      }
    SOLUTION
      public struct Counter
      {
          private int count;

          public int Current { get => count; }
      }
    SAME
  end

  def test_drops_readonly_from_structs
    assert_same_representation <<~SOLUTION, <<~SAME
      public readonly struct Point { }
    SOLUTION
      public struct Point { }
    SAME
  end

  def test_drops_system_before_names
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Biggest(int left, int right) => System.Math.Max(left, right);
    SOLUTION
      public static int Biggest(int left, int right) => Math.Max(left, right);
    SAME
  end

  def test_drops_system_before_types
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Basket
      {
          private System.Text.StringBuilder text;
      }
    SOLUTION
      public class Basket
      {
          private Text.StringBuilder text;
      }
    SAME
  end

  def test_drops_the_class_name_before_its_members
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          public static int Start() => 1;

          public int Next() => Counter.Start() + 1;
      }
    SOLUTION
      public class Counter
      {
          public static int Start() => 1;

          public int Next() => Start() + 1;
      }
    SAME
  end

  def test_drops_the_record_name_before_its_members
    assert_same_representation <<~SOLUTION, <<~SAME
      public record Counter
      {
          public static int Start() => 1;

          public int Next() => Counter.Start() + 1;
      }
    SOLUTION
      public record Counter
      {
          public static int Start() => 1;

          public int Next() => Start() + 1;
      }
    SAME
  end

  def test_drops_the_struct_name_before_its_members
    assert_same_representation <<~SOLUTION, <<~SAME
      public struct Counter
      {
          public static int Start() => 1;

          public int Next() => Counter.Start() + 1;
      }
    SOLUTION
      public struct Counter
      {
          public static int Start() => 1;

          public int Next() => Start() + 1;
      }
    SAME
  end

  def test_drops_this_before_a_name_that_is_also_a_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          private int count;

          public Counter(int count)
          {
              this.count = count;
          }
      }
    SOLUTION
      public class Counter
      {
          private int count;

          public Counter(int count)
          {
              count = count;
          }
      }
    SAME
  end

  def test_drops_this_before_method_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          public int Start() => 1;

          public int Next() => this.Start() + 1;
      }
    SOLUTION
      public class Counter
      {
          public int Start() => 1;

          public int Next() => Start() + 1;
      }
    SAME
  end

  def test_drops_this
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Counter
      {
          private int count;

          public Counter(int start)
          {
              this.count = start;
          }
      }
    SOLUTION
      public class Counter
      {
          private int count;

          public Counter(int start)
          {
              count = start;
          }
      }
    SAME
  end

  def test_drops_using
    assert_same_representation <<~SOLUTION, <<~SAME
      using System;
      using System.Linq;
      using static System.Math;
      using Point = (int Row, int Column);

      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SOLUTION
      public static class Maths
      {
          public static int Double(int number) => number * 2;
      }
    SAME
  end

  def test_keeps_and_with_true
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public static bool Check(bool enabled) => enabled && true;
    SOLUTION
      public static bool Check(bool enabled) => enabled;
    DIFFERENT
  end
end
