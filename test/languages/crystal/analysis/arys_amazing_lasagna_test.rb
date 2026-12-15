require "test_helper"

class CrystalArysAmazingLasagnaAnalysisTest < RosettaTest
  track "crystal"
  exercise "arys-amazing-lasagna"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Lasagna
        EXPECTED_MINUTES_IN_OVEN = 40

        def remaining_minutes_in_oven(actual)
          EXPECTED_MINUTES_IN_OVEN - actual
        end

        def preparation_time_in_minutes(layers)
          layers * 2
        end

        def total_time_in_minutes(layers, actual)
          preparation_time_in_minutes(layers) + actual
        end
      end
    SOLUTION
  end

  def test_repeats_the_preparation_time
    expected = [
      [
        "crystal.general.reuse (actionable)",
        { concept: "function", item_1: "Lasagna.total_time_in_minutes", item_2: "Lasagna.preparation_time_in_minutes" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      class Lasagna
        EXPECTED_MINUTES_IN_OVEN = 40

        def remaining_minutes_in_oven(actual)
          EXPECTED_MINUTES_IN_OVEN - actual
        end

        def preparation_time_in_minutes(layers)
          layers * 2
        end

        def total_time_in_minutes(layers, actual)
          layers * 2 + actual
        end
      end
    SOLUTION
  end

  def test_writes_the_oven_time_as_a_number
    expected = [
      [
        "crystal.general.reuse (actionable)",
        { concept: "constant", item_1: "Lasagna.remaining_minutes_in_oven", item_2: "Lasagna::EXPECTED_MINUTES_IN_OVEN" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      class Lasagna
        EXPECTED_MINUTES_IN_OVEN = 40

        def remaining_minutes_in_oven(actual)
          40 - actual
        end

        def preparation_time_in_minutes(layers)
          layers * 2
        end

        def total_time_in_minutes(layers, actual)
          preparation_time_in_minutes(layers) + actual
        end
      end
    SOLUTION
  end
end
