require_relative "stage_helper"

# Checks the exercises whose instructions ask the student to build what LINQ
# does: accumulate, list-ops and strain. Analysis::LinqMethods has its own
# test.
class CSharpLinqAnalysisTest < Minitest::Test
  include CSharpAnalysis

  def test_strain_with_method_syntax
    assert_equal [["csharp.general.do_not_use_linq", { methods: "Where" }]],
      comments("strain", strain("collection.Where(predicate)", "collection.Where(item => !predicate(item))"))
  end

  def test_strain_with_query_syntax
    assert_equal [["csharp.general.do_not_use_linq", { methods: "Select`, `Where" }]],
      comments("strain", strain("from item in collection where predicate(item) select item",
                                "from item in collection where !predicate(item) select item"))
  end

  def test_strain_without_linq
    assert_empty comments("strain", <<~CSHARP)
      public static class Strain
      {
          public static IEnumerable<T> Keep<T>(this IEnumerable<T> collection, Func<T, bool> predicate)
          {
              foreach (var item in collection)
                  if (predicate(item))
                      yield return item;
          }

          public static IEnumerable<T> Discard<T>(this IEnumerable<T> collection, Func<T, bool> predicate) =>
              collection.Keep(item => !predicate(item));
      }
    CSHARP
  end

  def test_accumulate
    assert_equal [["csharp.general.do_not_use_linq", { methods: "Select" }]],
      comments("accumulate", accumulate("=> collection.Select(func);"))
    assert_empty comments("accumulate", accumulate("{ foreach (var item in collection) yield return func(item); }"))
  end

  def test_list_ops_with_linq
    methods = "Aggregate`, `Concat`, `Count`, `Reverse`, `Select`, `SelectMany`, `ToList`, `Where"
    assert_equal [["csharp.general.do_not_use_linq", { methods: }]], comments("list-ops", <<~CSHARP)
      public static class ListOps
      {
          public static int Length<T>(List<T> input) => input.Count();
          public static List<T> Reverse<T>(List<T> input) => Enumerable.Reverse(input).ToList();
          public static List<TOut> Map<TIn, TOut>(List<TIn> input, Func<TIn, TOut> map) => input.Select(map).ToList();
          public static List<T> Filter<T>(List<T> input, Func<T, bool> predicate) => input.Where(predicate).ToList();
          public static TOut Foldl<TIn, TOut>(List<TIn> input, TOut start, Func<TOut, TIn, TOut> func) => input.Aggregate(start, func);
          public static TOut Foldr<TIn, TOut>(List<TIn> input, TOut start, Func<TIn, TOut, TOut> func) =>
              Enumerable.Reverse(input).Aggregate(start, (acc, item) => func(item, acc));
          public static List<T> Concat<T>(List<List<T>> input) => input.SelectMany(list => list).ToList();
          public static List<T> Append<T>(List<T> left, List<T> right) => left.Concat(right).ToList();
      }
    CSHARP
  end

  def test_list_ops_without_linq
    assert_empty comments("list-ops", <<~CSHARP)
      public static class ListOps
      {
          public static int Length<T>(List<T> input) => Foldl(input, 0, (count, _) => count + 1);
          public static List<T> Reverse<T>(List<T> input) => Foldl(input, new List<T>(), (acc, item) => [item, .. acc]);
          public static List<TOut> Map<TIn, TOut>(List<TIn> input, Func<TIn, TOut> map) =>
              Foldl(input, new List<TOut>(), (acc, item) => [.. acc, map(item)]);
          public static List<T> Filter<T>(List<T> input, Func<T, bool> predicate) =>
              Foldl(input, new List<T>(), (acc, item) => predicate(item) ? [.. acc, item] : acc);
          public static TOut Foldl<TIn, TOut>(List<TIn> input, TOut start, Func<TOut, TIn, TOut> func)
          {
              var acc = start;
              foreach (var item in input)
                  acc = func(acc, item);
              return acc;
          }
          public static TOut Foldr<TIn, TOut>(List<TIn> input, TOut start, Func<TIn, TOut, TOut> func) =>
              Foldl(Reverse(input), start, (acc, item) => func(item, acc));
          public static List<T> Concat<T>(List<List<T>> input) => Foldl(input, new List<T>(), Append);
          public static List<T> Append<T>(List<T> left, List<T> right) => [.. left, .. right];
      }
    CSHARP
  end

  def test_the_general_checks_still_run_without_linq
    assert_equal ["csharp.general.do_not_write_to_console"],
      comments("accumulate", accumulate("{ foreach (var item in collection) { Console.WriteLine(item); yield return func(item); } }"))
  end

  def test_other_exercises_may_use_linq
    leap = "public static class Leap
{
    public static bool IsLeapYear(int year) => new[] { 4 }.Any(d => year % d == 0);
}
"
    refute_includes comments("leap", leap), "csharp.general.do_not_use_linq"
  end

  private
  def strain(keep, discard)
    <<~CSHARP
      public static class Strain
      {
          public static IEnumerable<T> Keep<T>(this IEnumerable<T> collection, Func<T, bool> predicate) =>
              #{keep};

          public static IEnumerable<T> Discard<T>(this IEnumerable<T> collection, Func<T, bool> predicate) =>
              #{discard};
      }
    CSHARP
  end

  def accumulate(body)
    <<~CSHARP
      public static class AccumulateExtensions
      {
          public static IEnumerable<U> Accumulate<T, U>(this IEnumerable<T> collection, Func<T, U> func) #{body}
      }
    CSHARP
  end
end
