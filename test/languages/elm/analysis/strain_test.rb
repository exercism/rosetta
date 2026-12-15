require "test_helper"

class ElmStrainAnalysisTest < RosettaTest
  track "elm"
  exercise "strain"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      keep predicate list =
          List.foldr
              (\item kept ->
                  if predicate item then
                      item :: kept

                  else
                      kept
              )
              []
              list
    SOLUTION
  end

  def test_uses_list_filter_map
    assert_comments ["elm.strain.do_not_use_filter (essential)"], <<~SOLUTION
      keep predicate list =
          List.filterMap predicate list
    SOLUTION
  end

  def test_uses_list_filter
    assert_comments ["elm.strain.do_not_use_filter (essential)"], <<~SOLUTION
      keep predicate list =
          List.filter predicate list
    SOLUTION
  end
end
