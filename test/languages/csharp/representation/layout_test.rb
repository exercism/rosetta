require "test_helper"

class CSharpRepresentationLayoutTest < RosettaTest
  track "csharp"

  def test_ignores_braces_around_else_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      if (count > 0)
          Print(count);
      else
          Print(0);
    SOLUTION
      if (count > 0)
      {
          Print(count);
      }
      else
      {
          Print(0);
      }
    SAME
  end

  def test_ignores_braces_around_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      if (count > 0)
          Print(count);
      else if (count < 0)
          Print(0);
    SOLUTION
      if (count > 0)
      {
          Print(count);
      }
      else
      {
          if (count < 0)
          {
              Print(0);
          }
      }
    SAME
  end

  def test_ignores_braces_around_if_bodies
    assert_same_representation <<~SOLUTION, <<~SAME
      if (count > 0)
          Print(count);
    SOLUTION
      if (count > 0)
      {
          Print(count);
      }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      public static int Total(int left, int right, int third) => (left * right) + third;
    SOLUTION
      public static int Total(int left, int right, int third) => left * right + third;
    SAME
  end

  def test_ignores_collection_initializers
    solution = <<~SOLUTION
      var numbers = new List<int> { 1, 2 };
    SOLUTION
    assert_same_representation solution, <<~SAME
      var numbers = new List<int>() { 1, 2 };
    SAME
    refute_same_representation solution, <<~DIFFERENT
      var numbers = new List<int> { 1, 3 };
    DIFFERENT
  end

  def test_ignores_empty_brackets_before_initializers
    assert_same_representation <<~SOLUTION, <<~SAME
      var numbers = new List<int>() { 1 };
    SOLUTION
      var numbers = new List<int> { 1 };
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      public static    class Maths { public static int Add( int left,int right )
          {
                return left+right ;
          }
      }
    SOLUTION
      public static class Maths
      {
          public static int Add(int left, int right)
          {
              return left + right;
          }
      }
    SAME
  end

  def test_ignores_semicolons_after_types
    assert_same_representation <<~SOLUTION, <<~SAME
      public class Basket { };
    SOLUTION
      public class Basket { }
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      public enum Color { Red, Green, }
    SOLUTION
      public enum Color { Red, Green }
    SAME
  end

  def test_ignores_trailing_commas_in_initializers
    assert_same_representation <<~SOLUTION, <<~SAME
      var numbers = new[] { 1, 2, };
    SOLUTION
      var numbers = new[] { 1, 2 };
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "Car.cs" => <<~CAR, "Shop.cs" => <<~SHOP }
      public class Car
      {
          public int Wheels() => 4;
      }
    CAR
      public class Shop
      {
          public int Total(int[] items) => items.Sum();
      }
    SHOP
    same = { "Basket.cs" => <<~BASKET, "Vehicle.cs" => <<~VEHICLE }
      public class Shop
      {
          public int Total(int[] items) => items.Sum();
      }
    BASKET
      public class Car
      {
          public int Wheels() => 4;
      }
    VEHICLE
    assert_same_representation solution, same
  end

  def test_ignores_windows_line_endings
    assert_same_representation "var total = 1;\r\nvar count = 2;\r\n", <<~SAME
      var total = 1;
      var count = 2;
    SAME
  end
end
