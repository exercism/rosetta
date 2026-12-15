require "test_helper"

class JavaTwoFerAnalysisTest < RosettaTest
  track "java"
  exercise "two-fer"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              return "One for " + (name != null ? name : "you") + ", one for me.";
          }
      }
    SOLUTION
  end

  def test_hard_codes_the_names_from_the_tests
    assert_comments ["java.general.avoid_hard_coded_test_cases (essential)"], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              return name == null ? "One for you, one for me." : name.equals("Alice") ? "One for Alice, one for me." : "One for Bob, one for me.";
          }
      }
    SOLUTION
  end

  def test_returns_twice
    assert_comments ["java.two-fer.use_ternary_operator (actionable)", "java.two-fer.use_one_return (actionable)"], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              if (name == null) return "One for you, one for me.";
              return "One for " + name + ", one for me.";
          }
      }
    SOLUTION
  end

  def test_uses_formatted
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              return "One for %s, one for me.".formatted(name == null ? "you" : name);
          }
      }
    SOLUTION
  end

  def test_uses_if_with_a_return_in_each_branch
    assert_comments ["java.two-fer.use_ternary_operator (actionable)"], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              if (name == null) {
                  return "One for you, one for me.";
              } else {
                  return "One for " + name + ", one for me.";
              }
          }
      }
    SOLUTION
  end

  def test_uses_string_format
    assert_comments ["java.general.prefer_string_concatenation (informative)"], <<~SOLUTION
      class Twofer {
          String twofer(String name) {
              return String.format("One for %s, one for me.", name == null ? "you" : name);
          }
      }
    SOLUTION
  end
end
