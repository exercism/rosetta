require "test_helper"

class ElmCustomSetAnalysisTest < RosettaTest
  track "elm"
  exercise "custom-set"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      fromList list =
          List.foldl insert empty list
    SOLUTION
  end

  def test_uses_set_from_list
    assert_comments ["elm.custom-set.do_not_use_set (essential)"], <<~SOLUTION
      fromList list =
          Set.fromList list
    SOLUTION
  end
end
