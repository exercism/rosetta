require "test_helper"

class CSharpGeneralAnalysisTest < RosettaTest
  track "csharp"

  def test_allows_adding_a_number_to_a_string
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(int count) => "Count: " + count;
      }
    SOLUTION
  end

  def test_allows_adding_an_unknown_type
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => name.ToUpper() + "!";
      }
    SOLUTION
  end

  def test_allows_adding_numbers
    assert_comments [], <<~SOLUTION
      public static class Maths
      {
          public static int Double(int number) => number + number;
      }
    SOLUTION
  end

  def test_allows_constructor_setting_a_value_from_a_parameter
    assert_comments [], <<~SOLUTION
      public class Counter
      {
          public int Count { get; set; }

          public Counter(int count)
          {
              Count = count * 2;
          }
      }
    SOLUTION
  end

  def test_allows_main_method_that_is_not_static
    assert_comments [], <<~SOLUTION
      public class Greeting
      {
          public string Speak(string name) => $"Hello, {name}!";

          public void Main() { }
      }
    SOLUTION
  end

  def test_allows_null_coalescing
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name = null) => $"Hello, {name ?? "you"}!";
      }
    SOLUTION
  end

  def test_allows_returning_a_deconstructed_pair
    assert_comments [], <<~SOLUTION
      public static class Pairs
      {
          public static (int, int) Make()
          {
              var (left, right) = (1, 2);
              return (left, right);
          }
      }
    SOLUTION
  end

  def test_allows_returning_something_other_than_the_variable
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name)
          {
              var text = $"Hello, {name}";
              return text.ToUpper();
          }
      }
    SOLUTION
  end

  def test_assigns_then_returns
    assert_comments ["csharp.general.do_not_assign_and_return (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name)
          {
              var text = $"Hello, {name}!";
              return text;
          }
      }
    SOLUTION
  end

  def test_checks_for_is_null_with_a_ternary
    assert_comments ["csharp.general.use_null_coalescing_operator_not_null_check (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name = null) => $"Hello, {(name is null ? "you" : name)}!";
      }
    SOLUTION
  end

  def test_checks_for_not_null_with_a_ternary
    assert_comments ["csharp.general.use_null_coalescing_operator_not_null_check (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name = null) => $"Hello, {(name != null ? name : "you")}!";
      }
    SOLUTION
  end

  def test_checks_for_null_with_a_ternary
    assert_comments ["csharp.general.use_null_coalescing_operator_not_null_check (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name = null) => $"Hello, {(name == null ? "you" : name)}!";
      }
    SOLUTION
  end

  def test_constructor_sets_a_default_value
    assert_comments [["csharp.general.property_better_use_initializer (actionable)", { name: "Count" }]], <<~SOLUTION
      public class Counter
      {
          public int Count { get; set; }

          public Counter()
          {
              Count = 1;
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => $"Hello, {name}!";
      }
    SOLUTION
  end

  def test_has_main_method
    assert_comments ["csharp.general.has_main_method (essential)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => $"Hello, {name}!";

          public static void Main() { }
      }
    SOLUTION
  end

  def test_joins_strings_with_plus
    assert_comments ["csharp.general.use_string_interpolation_not_string_concatenation (informative)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => "Hello, " + name + "!";
      }
    SOLUTION
  end

  def test_joins_the_results_of_calls_with_plus
    assert_comments ["csharp.general.use_string_interpolation_not_string_concatenation (informative)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(int count) => count.ToString() + Unit();

          private static string Unit() => "kg";
      }
    SOLUTION
  end

  def test_method_that_only_returns
    assert_comments [["csharp.general.use_expression_bodied_member (informative)", { name: "Speak" }]], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name)
          {
              return $"Hello, {name}!";
          }
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["csharp.general.use_string_interpolation_not_string_format (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => string.Format("Hello, {0}!", name);
      }
    SOLUTION
  end

  def test_writes_to_the_console
    assert_comments ["csharp.general.do_not_write_to_console (actionable)"], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name)
          {
              Console.WriteLine(name);
              return $"Hello, {name}!";
          }
      }
    SOLUTION
  end
end
