require "test_helper"

class TypeScriptGeneralAnalysisTest < RosettaTest
  track "typescript"

  def test_allows_stub_throw
    assert_comments [], <<~SOLUTION
      export function add(left: number, right: number): number {
        throw new Error('Please implement the add function');
      }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      export const add = (left: number, right: number): number => left + right;
    SOLUTION
  end
end
