require "test_helper"

class ElmListOpsAnalysisTest < RosettaTest
  track "elm"
  exercise "list-ops"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      length list =
          foldl (\_ count -> count + 1) 0 list
    SOLUTION
  end

  def test_uses_list_length
    assert_comments ["elm.list-ops.do_not_use_list (essential)"], <<~SOLUTION
      length list =
          List.length list
    SOLUTION
  end
end
