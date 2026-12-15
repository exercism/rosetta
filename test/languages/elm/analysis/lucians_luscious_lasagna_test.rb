require "test_helper"

class ElmLuciansLusciousLasagnaAnalysisTest < RosettaTest
  track "elm"
  exercise "lucians-luscious-lasagna"

  def test_elapsed_time_without_preparation_time
    assert_comments ["elm.lucians-luscious-lasagna.reuse_functions (essential)"], <<~SOLUTION
      elapsedTimeInMinutes layers minutes =
          2 * layers + minutes
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      elapsedTimeInMinutes layers minutes =
          preparationTimeInMinutes layers + minutes
    SOLUTION
  end
end
