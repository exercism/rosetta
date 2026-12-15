require "test_helper"

class JavaTimFromMarketingAnalysisTest < RosettaTest
  track "java"
  exercise "tim-from-marketing"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Badge {
          String print(Integer id, String name, String department) {
              return (id == null ? "" : "[" + id + "] - ") + name;
          }
      }
    SOLUTION
  end

  def test_uses_formatted
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class Badge {
          String print(Integer id, String name, String department) {
              return "%s - %s".formatted(name, department);
          }
      }
    SOLUTION
  end

  def test_uses_optional
    assert_comments ["java.tim-from-marketing.use_null_literal (actionable)"], <<~SOLUTION
      class Badge {
          String print(Integer id, String name, String department) {
              return name + Optional.ofNullable(department).orElse("OWNER");
          }
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class Badge {
          String print(Integer id, String name, String department) {
              return String.format("%s - %s", name, department);
          }
      }
    SOLUTION
  end
end
