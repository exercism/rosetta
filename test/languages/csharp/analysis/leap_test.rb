require "test_helper"

class CSharpLeapAnalysisTest < RosettaTest
  track "csharp"
  exercise "leap"

  def test_allows_checking_400_first
    assert_comments [], <<~SOLUTION
      public static class Leap
      {
          public static bool IsLeapYear(int year) => year % 400 == 0 || (year % 4 == 0 && year % 100 != 0);
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      public static class Leap
      {
          public static bool IsLeapYear(int year) => year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }
    SOLUTION
  end

  def test_uses_if
    assert_comments ["csharp.leap.do_not_use_if_statement (actionable)"], <<~SOLUTION
      public static class Leap
      {
          public static bool IsLeapYear(int year)
          {
              if (year % 400 == 0)
                  return true;

              return year % 4 == 0 && year % 100 != 0;
          }
      }
    SOLUTION
  end

  def test_uses_is_leap_year
    assert_comments ["csharp.leap.do_not_use_is_leap_year (essential)"], <<~SOLUTION
      public static class Leap
      {
          public static bool IsLeapYear(int year) => DateTime.IsLeapYear(year);
      }
    SOLUTION
  end

  def test_uses_more_checks_than_needed
    assert_comments ["csharp.leap.use_minimum_number_of_checks (actionable)"], <<~SOLUTION
      public static class Leap
      {
          public static bool IsLeapYear(int year) => year % 4 == 0 && year % 100 != 0 || year % 4 == 0 && year % 400 == 0;
      }
    SOLUTION
  end
end
