require "test_helper"

class ElmMariosMarvellousLasagnaAnalysisTest < RosettaTest
  track "elm"
  exercise "marios-marvellous-lasagna"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      remainingTimeInMinutes layers minutes =
          let
              preparation =
                  2 * layers
          in
          preparation + 40 - minutes
    SOLUTION
  end

  def test_remaining_time_without_let
    assert_comments ["elm.marios-marvellous-lasagna.use_let (essential)"], <<~SOLUTION
      remainingTimeInMinutes layers minutes =
          2 * layers + 40 - minutes
    SOLUTION
  end
end
