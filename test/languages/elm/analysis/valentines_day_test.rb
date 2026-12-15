require "test_helper"

class ElmValentinesDayAnalysisTest < RosettaTest
  track "elm"
  exercise "valentines-day"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      rateActivity activity =
          case activity of
              BoardGame ->
                  No

              _ ->
                  Maybe
    SOLUTION
  end

  def test_rate_activity_without_case
    assert_comments ["elm.valentines-day.use_case_statement (essential)"], <<~SOLUTION
      rateActivity activity =
          if activity == BoardGame then
              No

          else
              Maybe
    SOLUTION
  end
end
