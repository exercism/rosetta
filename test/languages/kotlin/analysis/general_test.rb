require "test_helper"

class KotlinGeneralAnalysisTest < RosettaTest
  track "kotlin"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      fun add(left: Int, right: Int): Int = left + right
    SOLUTION
  end
end
