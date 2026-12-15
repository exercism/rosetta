require "test_helper"

class JavaSalaryCalculatorAnalysisTest < RosettaTest
  track "java"
  exercise "salary-calculator"

  def test_bonus_multiplier_without_a_ternary
    assert_comments [["java.salary-calculator.use_ternary_operators (essential)", { inMethod: "bonusMultiplier" }]], <<~SOLUTION
      class SalaryCalculator {
          int bonusMultiplier(int productsSold) {
              if (productsSold < 20) {
                  return 10;
              }
              return 13;
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class SalaryCalculator {
          double salaryMultiplier(int daysSkipped) {
              return daysSkipped < 5 ? 1.0 : 0.85;
          }

          int bonusMultiplier(int productsSold) {
              return productsSold < 20 ? 10 : 13;
          }

          double bonusForProductsSold(int productsSold) {
              return productsSold * bonusMultiplier(productsSold);
          }

          double finalSalary(int daysSkipped, int productsSold) {
              double salary = 1000 * salaryMultiplier(daysSkipped) + bonusForProductsSold(productsSold);
              return salary > 2000 ? 2000 : salary;
          }
      }
    SOLUTION
  end

  def test_final_salary_without_a_ternary
    assert_comments [["java.salary-calculator.use_ternary_operators (essential)", { inMethod: "finalSalary" }]], <<~SOLUTION
      class SalaryCalculator {
          double finalSalary(int daysSkipped, int productsSold) {
              double salary = 1000 * salaryMultiplier(daysSkipped) + bonusForProductsSold(productsSold);
              if (salary > 2000) {
                  return 2000;
              }
              return salary;
          }
      }
    SOLUTION
  end

  def test_repeats_the_bonus_multiplier
    expected = [
      ["java.general.reuse_code (actionable)", { callingMethod: "bonusForProductsSold", methodToCall: "bonusMultiplier" }]
    ]
    assert_comments expected, <<~SOLUTION
      class SalaryCalculator {
          double bonusForProductsSold(int productsSold) {
              return productsSold * (productsSold < 20 ? 10 : 13);
          }
      }
    SOLUTION
  end

  def test_repeats_the_bonus
    expected = [
      ["java.general.reuse_code (actionable)", { callingMethod: "finalSalary", methodToCall: "bonusForProductsSold" }]
    ]
    assert_comments expected, <<~SOLUTION
      class SalaryCalculator {
          double finalSalary(int daysSkipped, int productsSold) {
              double salary = 1000 * salaryMultiplier(daysSkipped) + productsSold * 10;
              return salary > 2000 ? 2000 : salary;
          }
      }
    SOLUTION
  end

  def test_repeats_the_salary_multiplier
    expected = [
      ["java.general.reuse_code (actionable)", { callingMethod: "finalSalary", methodToCall: "salaryMultiplier" }]
    ]
    assert_comments expected, <<~SOLUTION
      class SalaryCalculator {
          double finalSalary(int daysSkipped, int productsSold) {
              double salary = 1000 * (daysSkipped < 5 ? 1.0 : 0.85) + bonusForProductsSold(productsSold);
              return salary > 2000 ? 2000 : salary;
          }
      }
    SOLUTION
  end

  def test_salary_multiplier_without_a_ternary
    assert_comments [["java.salary-calculator.use_ternary_operators (essential)", { inMethod: "salaryMultiplier" }]], <<~SOLUTION
      class SalaryCalculator {
          double salaryMultiplier(int daysSkipped) {
              if (daysSkipped < 5) {
                  return 1.0;
              }
              return 0.85;
          }
      }
    SOLUTION
  end
end
