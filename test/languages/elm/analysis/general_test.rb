require "test_helper"

class ElmGeneralAnalysisTest < RosettaTest
  track "elm"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      double count =
          count * 2
    SOLUTION
  end
end
