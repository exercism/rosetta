require "test_helper"

class ElixirLasagnaAnalysisTest < RosettaTest
  track "elixir"
  exercise "lasagna"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Lasagna do
        def expected_minutes_in_oven, do: 40
        def remaining_minutes_in_oven(minutes), do: expected_minutes_in_oven() - minutes
        def preparation_time_in_minutes(layers), do: layers * 2
        def total_time_in_minutes(layers, minutes), do: preparation_time_in_minutes(layers) + minutes
      end
    SOLUTION
  end

  def test_repeats_the_expected_minutes
    assert_comments ["elixir.lasagna.function_reuse (actionable)"], <<~SOLUTION
      defmodule Lasagna do
        def expected_minutes_in_oven, do: 40
        def remaining_minutes_in_oven(minutes), do: 40 - minutes
      end
    SOLUTION
  end

  def test_repeats_the_preparation_time
    assert_comments ["elixir.lasagna.function_reuse (actionable)"], <<~SOLUTION
      defmodule Lasagna do
        def preparation_time_in_minutes(layers), do: layers * 2
        def total_time_in_minutes(layers, minutes), do: layers * 2 + minutes
      end
    SOLUTION
  end
end
