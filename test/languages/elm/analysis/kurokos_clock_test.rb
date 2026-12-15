require "test_helper"

class ElmKurokosClockAnalysisTest < RosettaTest
  track "elm"
  exercise "kurokos-clock"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      showDateTime locale posix =
          showLocalDate locale posix ++ " " ++ showLocalTime locale posix
    SOLUTION
  end

  def test_show_date_time_without_show_local_time
    assert_comments ["elm.kurokos-clock.use_showLocalDate_and_showLocalTime (essential)"], <<~SOLUTION
      showDateTime locale posix =
          showLocalDate locale posix
    SOLUTION
  end
end
