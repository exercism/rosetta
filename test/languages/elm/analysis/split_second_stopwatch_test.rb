require "test_helper"

class ElmSplitSecondStopwatchAnalysisTest < RosettaTest
  track "elm"
  exercise "split-second-stopwatch"

  def test_allows_exposing_everything
    assert_comments [], <<~SOLUTION
      module SplitSecondStopwatch exposing (..)


      type Stopwatch
          = Stopwatch { laps : List Int }
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      module SplitSecondStopwatch exposing (Stopwatch, new)


      type Stopwatch
          = Stopwatch { laps : List Int }
    SOLUTION
  end

  def test_exposes_the_constructors_of_stopwatch
    assert_comments ["elm.split-second-stopwatch.no_stopwatch_export_all (essential)"], <<~SOLUTION
      module SplitSecondStopwatch exposing (Stopwatch(..), new)


      type Stopwatch
          = Stopwatch { laps : List Int }
    SOLUTION
  end

  def test_stopwatch_as_a_type_alias
    assert_comments ["elm.split-second-stopwatch.no_stopwatch_type_alias (essential)"], <<~SOLUTION
      type alias Stopwatch =
          { laps : List Int }
    SOLUTION
  end
end
