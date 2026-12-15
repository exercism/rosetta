require "test_helper"

class JavaScriptGeneralAnalysisTest < RosettaTest
  track "javascript"

  def test_allows_throw_with_another_message
    assert_comments [], <<~SOLUTION
      export function add(left, right) {
        if (left < 0) throw new Error('Left must be positive');
        return left + right;
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const add = (left, right) => left + right;
    SOLUTION
  end

  def test_leaves_in_stub_in_a_method
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      class Calculator {
        add(left, right) {
          throw new Error('Please implement the add method');
        }
      }
    SOLUTION
  end

  def test_leaves_in_stub_in_an_arrow_function
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export const add = (left, right) => {
        throw new Error('Please implement the add function');
      };
    SOLUTION
  end

  def test_leaves_in_stub_that_says_implement_the
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export function add(left, right) {
        throw new Error('Implement the add function');
      }
    SOLUTION
  end

  def test_leaves_in_stub_that_says_please_implement
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export function add(left, right) {
        throw new Error('Please implement the add function');
      }
    SOLUTION
  end

  def test_leaves_in_stub_that_says_remove_this_line
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export function add(left, right) {
        return left + right;
        throw new Error('Remove this line and implement the function');
      }
    SOLUTION
  end

  def test_leaves_in_stub_that_says_remove_this_statement
    assert_comments ["javascript.general.remove_stub_throw (essential)"], <<~SOLUTION
      export function add(left, right) {
        throw new Error('Remove this statement and implement this function');
      }
    SOLUTION
  end
end
