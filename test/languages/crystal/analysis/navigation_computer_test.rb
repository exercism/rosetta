require "test_helper"

class CrystalNavigationComputerAnalysisTest < RosettaTest
  track "crystal"
  exercise "navigation-computer"

  def test_allows_converting_a_variable
    assert_comments [], <<~SOLUTION
      class Navigation
        def correct_area_analysis(measurement)
          measurement.to_u32
        end
      end
    SOLUTION
  end

  def test_converts_a_literal_with_to_i
    assert_comments ["crystal.navigation-computer.to_i (actionable)"], <<~SOLUTION
      class Navigation
        MARS_DISTANCE = 227_940_000.to_i
      end
    SOLUTION
  end

  def test_converts_a_literal_with_to_i_64
    assert_comments ["crystal.navigation-computer.to_i (actionable)"], <<~SOLUTION
      class Navigation
        NEPTUNE_DISTANCE = 4_400_000_000.to_i64
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Navigation
        NEPTUNE_DISTANCE = 4_400_000_000_i64
      end
    SOLUTION
  end
end
