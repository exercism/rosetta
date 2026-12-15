require "test_helper"

class CSharpRepresentationKeptApartTest < RosettaTest
  track "csharp"

  def test_keeps_arguments_before_initializers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var numbers = new List<int>(2) { 1 };
    SOLUTION
      var numbers = new List<int> { 1 };
    DIFFERENT
  end

  def test_keeps_array_ranks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public class Grid
      {
          private int[] cells;
      }
    SOLUTION
      public class Grid
      {
          private int[,] cells;
      }
    DIFFERENT
  end

  def test_keeps_await_foreach_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      foreach (var item in Items()) { }
    SOLUTION
      await foreach (var item in Items()) { }
    DIFFERENT
  end

  def test_keeps_await_using_declarations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      using var reader = Open();
    SOLUTION
      await using var reader = Open();
    DIFFERENT
  end

  def test_keeps_await_using_statements_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      using (Open()) { }
    SOLUTION
      await using (Open()) { }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public static int Total(int left, int right, int third) => (left + right) * third;
    SOLUTION
      public static int Total(int left, int right, int third) => left + right * third;
    DIFFERENT
  end

  def test_keeps_class_and_struct_constraints_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public class Box<T> where T : class { }
    SOLUTION
      public class Box<T> where T : struct { }
    DIFFERENT
  end

  def test_keeps_else_with_its_nearest_if
    solution = <<~SOLUTION
      if (count > 0)
          if (count > 10)
              Print(count);
          else
              Print(0);
    SOLUTION
    assert_same_representation solution, <<~SAME
      if (count > 0)
      {
          if (count > 10)
          {
              Print(count);
          }
          else
          {
              Print(0);
          }
      }
    SAME
    refute_same_representation solution, <<~DIFFERENT
      if (count > 0)
      {
          if (count > 10)
          {
              Print(count);
          }
      }
      else
      {
          Print(0);
      }
    DIFFERENT
  end

  def test_keeps_empty_initializers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var names = new Dictionary<int, string> { };
    SOLUTION
      var names = new Dictionary<int, string>();
    DIFFERENT
  end

  def test_keeps_for_loop_parts_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for (;; count++) { }
    SOLUTION
      for (count++;;) { }
    DIFFERENT
  end

  def test_keeps_implicit_array_ranks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var cells = new[] { 1 };
    SOLUTION
      var cells = new[,] { { 1 } };
    DIFFERENT
  end

  def test_keeps_indexers_of_other_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var names = new Lookup<int, string> { [1] = "one" };
    SOLUTION
      var names = new Lookup<int, string> { { 1, "one" } };
    DIFFERENT
  end

  def test_keeps_nullable_class_constraints_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public class Box<T> where T : class { }
    SOLUTION
      public class Box<T> where T : class? { }
    DIFFERENT
  end

  def test_keeps_object_initializers_apart_from_collection_initializers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var point = new Point { Row = 0, Column = 0 };
    SOLUTION
      var point = new Point { 0, 0 };
    DIFFERENT
  end

  def test_keeps_record_structs_apart_from_record_classes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public record struct Point(int Row);
    SOLUTION
      public record class Point(int Row);
    DIFFERENT
  end

  def test_keeps_record_structs_apart_from_records
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public record struct Point(int Row);
    SOLUTION
      public record Point(int Row);
    DIFFERENT
  end

  def test_keeps_unbound_generic_commas_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var type = typeof(Lookup<,>);
    SOLUTION
      var type = typeof(Lookup<>);
    DIFFERENT
  end

  def test_keeps_using_declarations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var reader = Open();
    SOLUTION
      using var reader = Open();
    DIFFERENT
  end
end
