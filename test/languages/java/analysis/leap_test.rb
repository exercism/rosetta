require "test_helper"

class JavaLeapAnalysisTest < RosettaTest
  track "java"
  exercise "leap"

  def test_allows_one_ternary
    assert_comments [], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year % 100 == 0 ? year % 400 == 0 : year % 4 == 0;
          }
      }
    SOLUTION
  end

  def test_allows_other_java_imports
    assert_comments [], <<~SOLUTION
      import java.util.List;

      class Leap {
          boolean isLeapYear(int year) {
              return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
          }
      }
    SOLUTION
  end

  def test_hard_codes_the_years_from_the_tests
    assert_comments ["java.general.avoid_hard_coded_test_cases (essential)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year == 1960 || year == 1996 || year == 2000 && year != 2400;
          }
      }
    SOLUTION
  end

  def test_imports_year
    assert_comments ["java.leap.no_built_in_methods (essential)"], <<~SOLUTION
      import java.time.Year;

      class Leap {
          boolean isLeapYear(int year) {
              return Year.isLeap(year);
          }
      }
    SOLUTION
  end

  def test_nests_ternaries_in_the_else
    assert_comments ["java.leap.avoid_multiple_ternary (actionable)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year % 100 == 0 ? year % 400 == 0 : year % 4 == 0 ? true : false;
          }
      }
    SOLUTION
  end

  def test_nests_ternaries_in_the_then
    assert_comments ["java.leap.avoid_multiple_ternary (actionable)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year % 4 == 0 ? year % 100 == 0 ? year % 400 == 0 : true : false;
          }
      }
    SOLUTION
  end

  def test_uses_gregorian_calendar_by_its_full_name
    assert_comments ["java.leap.no_built_in_methods (essential)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return new java.util.GregorianCalendar().isLeapYear(year);
          }
      }
    SOLUTION
  end

  def test_uses_if
    assert_comments ["java.leap.avoid_if_statements (actionable)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              if (year % 100 == 0) {
                  return year % 400 == 0;
              }
              return year % 4 == 0;
          }
      }
    SOLUTION
  end

  def test_uses_more_checks_than_needed
    assert_comments ["java.leap.use_minimum_number_of_checks (actionable)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return year % 4 == 0 && year % 100 != 0 || year % 4 == 0 && year % 400 == 0;
          }
      }
    SOLUTION
  end

  def test_uses_year_by_its_full_name
    assert_comments ["java.leap.no_built_in_methods (essential)"], <<~SOLUTION
      class Leap {
          boolean isLeapYear(int year) {
              return java.time.Year.isLeap(year);
          }
      }
    SOLUTION
  end
end
