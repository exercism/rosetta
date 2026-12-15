require "test_helper"

class CSharpTwoFerAnalysisTest < RosettaTest
  track "csharp"
  exercise "two-fer"

  def test_allows_another_class_name
    assert_comments [], <<~SOLUTION
      public static class Greeting
      {
          public static string Speak(string name) => $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_allows_null_default_with_null_coalescing
    assert_comments [], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = null) => $"One for {name ?? "you"}, one for me.";
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = "you") => $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_overload_without_a_name
    assert_comments ["csharp.two-fer.use_default_value_not_overloads (essential)"], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak() => Speak("you");

          public static string Speak(string name) => $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_uses_a_default_other_than_you
    assert_comments [["csharp.two-fer.invalid_default_value (actionable)", { name: "name", value: "\"Bob\"" }]], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = "Bob") => $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_uses_is_null_or_empty
    assert_comments ["csharp.two-fer.use_null_coalescing_operator_not_is_null_or_empty (actionable)"], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = null) => string.IsNullOrEmpty(name) ? "One for you, one for me." : $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_uses_is_null_or_white_space
    assert_comments ["csharp.two-fer.use_null_coalescing_operator_not_is_null_or_white_space (actionable)"], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = null) => string.IsNullOrWhiteSpace(name) ? "One for you, one for me." : $"One for {name}, one for me.";
      }
    SOLUTION
  end

  def test_uses_string_concat
    assert_comments ["csharp.two-fer.use_string_interpolation_not_string_concat (actionable)"], <<~SOLUTION
      public static class TwoFer
      {
          public static string Speak(string name = "you") => string.Concat("One for ", name, ", one for me.");
      }
    SOLUTION
  end
end
