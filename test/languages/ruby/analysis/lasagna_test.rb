require "test_helper"

class RubyLasagnaAnalysisTest < RosettaTest
  track "ruby"
  exercise "lasagna"

  def test_allows_a_number_in_other_methods
    assert_comments [], <<~SOLUTION
      class Lasagna
        def remaining_minutes_in_oven(actual_minutes_in_oven)
          actual_minutes_in_oven * 2
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      class Lasagna
        EXPECTED_MINUTES_IN_OVEN = 40
        PREPARATION_MINUTES_PER_LAYER = 2

        def remaining_minutes_in_oven(actual_minutes_in_oven)
          EXPECTED_MINUTES_IN_OVEN - actual_minutes_in_oven
        end

        def preparation_time_in_minutes(layers)
          layers * PREPARATION_MINUTES_PER_LAYER
        end

        def total_time_in_minutes(number_of_layers:, actual_minutes_in_oven:)
          preparation_time_in_minutes(number_of_layers) + actual_minutes_in_oven
        end
      end
    SOLUTION
  end

  def test_repeats_the_preparation_time
    expected = [
      ["ruby.general.reuse_method (actionable)", { method: "total_time_in_minutes", helper: "preparation_time_in_minutes" }]
    ]
    assert_comments expected, <<~SOLUTION
      class Lasagna
        PREPARATION_MINUTES_PER_LAYER = 2

        def preparation_time_in_minutes(layers)
          layers * PREPARATION_MINUTES_PER_LAYER
        end

        def total_time_in_minutes(number_of_layers:, actual_minutes_in_oven:)
          number_of_layers * PREPARATION_MINUTES_PER_LAYER + actual_minutes_in_oven
        end
      end
    SOLUTION
  end

  def test_uses_a_number_for_the_layer_time
    assert_comments [["ruby.general.magic_number (actionable)", { number: 2 }]], <<~SOLUTION
      class Lasagna
        def preparation_time_in_minutes(layers)
          layers * 2
        end
      end
    SOLUTION
  end
end
