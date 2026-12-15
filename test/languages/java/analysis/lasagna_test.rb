require "test_helper"

class JavaLasagnaAnalysisTest < RosettaTest
  track "java"
  exercise "lasagna"

  def test_allows_calls_with_this
    assert_comments [], <<~SOLUTION
      class Lasagna {
          int totalTimeInMinutes(int layers, int actualMinutes) {
              return this.preparationTimeInMinutes(layers) + actualMinutes;
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Lasagna {
          int expectedMinutesInOven() {
              return 40;
          }

          int remainingMinutesInOven(int actualMinutes) {
              return expectedMinutesInOven() - actualMinutes;
          }

          int preparationTimeInMinutes(int layers) {
              return layers * 2;
          }

          int totalTimeInMinutes(int layers, int actualMinutes) {
              return preparationTimeInMinutes(layers) + actualMinutes;
          }
      }
    SOLUTION
  end

  def test_has_main_method
    assert_comments ["java.general.do_not_use_main_method (essential)"], <<~SOLUTION
      class Lasagna {
          public static void main(String[] args) {
          }
      }
    SOLUTION
  end

  def test_leaves_in_todo_comment
    assert_comments ["java.general.remove_todo_comments (actionable)"], <<~SOLUTION
      class Lasagna {
          int expectedMinutesInOven() {
              // TODO: Implement
              return 40;
          }
      }
    SOLUTION
  end

  def test_prints_a_value
    assert_comments ["java.general.avoid_print_statements (actionable)"], <<~SOLUTION
      class Lasagna {
          int expectedMinutesInOven() {
              System.out.println(40);
              return 40;
          }
      }
    SOLUTION
  end

  def test_repeats_the_expected_minutes
    expected = [
      ["java.general.reuse_code (actionable)", { callingMethod: "remainingMinutesInOven", methodToCall: "expectedMinutesInOven" }]
    ]
    assert_comments expected, <<~SOLUTION
      class Lasagna {
          int remainingMinutesInOven(int actualMinutes) {
              return 40 - actualMinutes;
          }
      }
    SOLUTION
  end

  def test_repeats_the_preparation_time
    expected = [
      ["java.general.reuse_code (actionable)", { callingMethod: "totalTimeInMinutes", methodToCall: "preparationTimeInMinutes" }]
    ]
    assert_comments expected, <<~SOLUTION
      class Lasagna {
          int totalTimeInMinutes(int layers, int actualMinutes) {
              return layers * 2 + actualMinutes;
          }
      }
    SOLUTION
  end
end
