require "test_helper"

class CrystalWellingtonsWeatherStationAnalysisTest < RosettaTest
  track "crystal"
  exercise "wellingtons-weather-station"

  def test_allows_if_in_another_method
    assert_comments [], <<~SOLUTION
      class Temperature
        def round(celsius)
          if celsius
            1
          end
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Temperature
        def number_missing_sensors(sensors)
          (4 - sensors % 4) % 4
        end
      end
    SOLUTION
  end

  def test_uses_if
    assert_comments ["crystal.wellingtons-weather-station.do_not_use_if_statement (actionable)"], <<~SOLUTION
      class Temperature
        def number_missing_sensors(sensors)
          if sensors % 4 == 0
            0
          else
            4 - sensors % 4
          end
        end
      end
    SOLUTION
  end
end
