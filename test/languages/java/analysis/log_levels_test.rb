require "test_helper"

class JavaLogLevelsAnalysisTest < RosettaTest
  track "java"
  exercise "log-levels"

  def test_allows_string_format_in_another_method
    assert_comments [], <<~SOLUTION
      class LogLevels {
          static String message(String logLine) {
              return String.format("%s", logLine.substring(9).trim());
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class LogLevels {
          static String reformat(String logLine) {
              return message(logLine) + " (" + logLevel(logLine) + ")";
          }
      }
    SOLUTION
  end

  def test_repeats_the_level
    assert_comments [["java.general.reuse_code (actionable)", { callingMethod: "reformat", methodToCall: "logLevel" }]], <<~SOLUTION
      class LogLevels {
          static String reformat(String logLine) {
              return message(logLine) + " (" + logLine.substring(1, 6) + ")";
          }
      }
    SOLUTION
  end

  def test_repeats_the_message
    assert_comments [["java.general.reuse_code (actionable)", { callingMethod: "reformat", methodToCall: "message" }]], <<~SOLUTION
      class LogLevels {
          static String reformat(String logLine) {
              return logLine.substring(9).trim() + " (" + logLevel(logLine) + ")";
          }
      }
    SOLUTION
  end

  def test_uses_formatted
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class LogLevels {
          static String reformat(String logLine) {
              return "%s (%s)".formatted(message(logLine), logLevel(logLine));
          }
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class LogLevels {
          static String reformat(String logLine) {
              return String.format("%s (%s)", message(logLine), logLevel(logLine));
          }
      }
    SOLUTION
  end
end
