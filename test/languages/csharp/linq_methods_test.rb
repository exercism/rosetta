require_relative "stage_helper"

# Checks C#'s Analysis::LinqMethods, on a class with the given members.
class CSharpLinqMethodsTest < Minitest::Test
  include CSharpAnalysis

  def test_method_syntax
    assert_equal ["Where"], linq("IEnumerable<int> F(IEnumerable<int> xs) => xs.Where(x => x > 1);")
    assert_equal ["Select"], linq("IEnumerable<int> F(IEnumerable<int> xs) => xs.Select<int, int>(x => x);")
    assert_equal ["Count"], linq("int F(List<int> xs) => xs.Count();")
    assert_equal ["Sum"], linq("private List<int> _xs = new();", "int F() => _xs.Sum();")
  end

  def test_each_name_once_and_sorted
    assert_equal %w[Select ToList Where],
      linq("List<int> F(List<int> xs) => xs.Where(x => x > 1).ToList();", "List<int> G(List<int> xs) => xs.Select(x => x).ToList();")
  end

  def test_calls_on_the_linq_classes
    assert_equal ["Range"], linq("IEnumerable<int> F() => Enumerable.Range(1, 3);")
    assert_equal ["Reverse"], linq("IEnumerable<int> F(List<int> xs) => Enumerable.Reverse(xs);")
  end

  def test_query_syntax
    assert_equal %w[Select Where], linq("IEnumerable<int> F(int[] xs) => from x in xs where x > 1 select x;")
    assert_equal %w[OrderBy Select], linq("IEnumerable<int> F(int[] xs) => from x in xs orderby x descending select x;")
    assert_equal %w[Select SelectMany], linq("IEnumerable<int> F(int[] xs) => from x in xs from y in xs select x + y;")
    assert_equal %w[GroupBy Join Select], linq("IEnumerable<int> F(int[] xs) => " \
                                               "from x in xs join y in xs on x equals y group x by y into g select g.Key;")
  end

  def test_names_that_other_types_share
    assert_empty linq("bool F(int[] xs) => xs.Contains(1);")
    assert_empty linq("void F(List<int> xs) => xs.Reverse();")
    assert_empty linq("int[] F(List<int> xs) => xs.ToArray();")
    assert_empty linq("StringBuilder F(StringBuilder sb) => sb.Append(1);")
  end

  def test_calls_on_other_types
    assert_empty linq("int F() => Math.Max(1, 2);")
    assert_empty linq('string F() => string.Concat("a", "b");')
    assert_empty linq('string F() => String.Join(",", "b");')
    assert_empty linq("List<int> F(List<int> xs) => ListOps.Concat(xs);")
  end

  def test_the_solutions_own_extension_methods
    assert_empty linq("public static IEnumerable<T> Where<T>(this IEnumerable<T> xs, Func<T, bool> p) =>",
                      "    throw new NotImplementedException();",
                      "public static IEnumerable<int> F(IEnumerable<int> xs) => xs.Where(x => x > 1);")
    assert_equal ["Concat"], linq("public static List<T> Concat<T>(List<List<T>> lists) => lists[0];",
                                  "public static IEnumerable<int> F(List<int> xs, List<int> ys) => xs.Concat(ys);"),
      "a Concat that isn't an extension method can't be called on xs"
  end

  def test_code_without_linq
    assert_empty linq("IEnumerable<int> F(IEnumerable<int> xs) { foreach (var x in xs) yield return x * 2; }")
    assert_empty linq("int F(List<int> xs) => xs.Count;")
    assert_empty linq("List<int> F(List<int> xs) => [.. xs, 1];")
  end

  private
  def linq(*members)
    tree = analysis_tree("public static class Solution\n{\n#{members.map { |member| "    #{member}\n" }.join}}\n")
    Rosetta::Languages::CSharp::Analysis::LinqMethods.(tree)
  end
end
