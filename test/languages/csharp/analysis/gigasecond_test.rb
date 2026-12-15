require "test_helper"

class CSharpGigasecondAnalysisTest < RosettaTest
  track "csharp"
  exercise "gigasecond"

  def test_adds_a_time_span
    assert_comments ["csharp.gigasecond.use_add_seconds (actionable)"], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment + TimeSpan.FromSeconds(1e9);
      }
    SOLUTION
  end

  def test_adds_days
    assert_comments ["csharp.gigasecond.use_add_seconds (actionable)"], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment.AddDays(11574.074074074);
      }
    SOLUTION
  end

  def test_allows_a_date_time_from_parts
    assert_comments [], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => new DateTime(2000, 1, 1).AddSeconds(1e9);
      }
    SOLUTION
  end

  def test_allows_digit_separators
    assert_comments [], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment.AddSeconds(1_000_000_000);
      }
    SOLUTION
  end

  def test_creates_a_date_time
    assert_comments ["csharp.gigasecond.do_not_create_datetime (essential)"], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => new DateTime(moment.Ticks + 10000000000000000);
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment.AddSeconds(1e9);
      }
    SOLUTION
  end

  def test_uses_math_pow
    assert_comments [["csharp.gigasecond.use_1e9_not_math_pow (informative)", { value: "Math.Pow(10, 9)" }]], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment.AddSeconds(Math.Pow(10, 9));
      }
    SOLUTION
  end

  def test_writes_the_number_out
    assert_comments [["csharp.gigasecond.use_1e9_or_digit_separator (informative)", { value: "1000000000" }]], <<~SOLUTION
      public static class Gigasecond
      {
          public static DateTime Add(DateTime moment) => moment.AddSeconds(1000000000);
      }
    SOLUTION
  end
end
