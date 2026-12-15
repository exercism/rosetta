require "test_helper"

class JavaGeneralAnalysisTest < RosettaTest
  track "java"

  def test_allows_calls_on_other_system_classes
    assert_comments [], <<~SOLUTION
      class Counter {
          int next(int count) {
              return Math.max(count, 0) + 1;
          }
      }
    SOLUTION
  end

  def test_allows_main_method_that_is_not_static
    assert_comments [], <<~SOLUTION
      class Counter {
          public void main(String[] args) {
          }
      }
    SOLUTION
  end

  def test_allows_method_named_main_that_returns_a_value
    assert_comments [], <<~SOLUTION
      class Counter {
          public static int main(String[] args) {
              return 1;
          }
      }
    SOLUTION
  end

  def test_allows_other_comments
    assert_comments [], <<~SOLUTION
      class Counter {
          int next(int count) {
              // One more
              return count + 1;
          }
      }
    SOLUTION
  end

  def test_allows_todo_in_a_string
    assert_comments [], <<~SOLUTION
      class Counter {
          String label() {
              return "TODO";
          }
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Counter {
          int next(int count) {
              return count + 1;
          }
      }
    SOLUTION
  end

  def test_has_main_method
    assert_comments ["java.general.do_not_use_main_method (essential)"], <<~SOLUTION
      class Counter {
          int next(int count) {
              return count + 1;
          }

          public static void main(String[] args) {
          }
      }
    SOLUTION
  end

  def test_leaves_in_todo_block_comment
    assert_comments ["java.general.remove_todo_comments (actionable)"], <<~SOLUTION
      class Counter {
          int next(int count) {
              /* TODO: Implement */
              return count + 1;
          }
      }
    SOLUTION
  end

  def test_leaves_in_todo_comment
    assert_comments ["java.general.remove_todo_comments (actionable)"], <<~SOLUTION
      class Counter {
          int next(int count) {
              // TODO: Implement
              return count + 1;
          }
      }
    SOLUTION
  end

  def test_prints_with_system_err
    assert_comments ["java.general.avoid_print_statements (actionable)"], <<~SOLUTION
      class Counter {
          int next(int count) {
              System.err.print(count);
              return count + 1;
          }
      }
    SOLUTION
  end

  def test_prints_with_system_out
    assert_comments ["java.general.avoid_print_statements (actionable)"], <<~SOLUTION
      class Counter {
          int next(int count) {
              System.out.println(count);
              return count + 1;
          }
      }
    SOLUTION
  end
end
