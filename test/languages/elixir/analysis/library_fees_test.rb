require "test_helper"

class ElixirLibraryFeesAnalysisTest < RosettaTest
  track "elixir"
  exercise "library-fees"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule LibraryFees do
        def calculate_late_fee(checkout, return, rate) do
          planned = checkout |> datetime_from_string() |> return_date()
          actual = datetime_from_string(return)
          fee = days_late(planned, actual) * rate
          if monday?(actual), do: floor(fee * 0.5), else: fee
        end
      end
    SOLUTION
  end

  def test_late_fee_without_monday
    assert_comments ["elixir.library-fees.function_reuse (essential)"], <<~SOLUTION
      defmodule LibraryFees do
        def calculate_late_fee(checkout, return, rate) do
          planned = checkout |> datetime_from_string() |> return_date()
          actual = datetime_from_string(return)
          fee = days_late(planned, actual) * rate
          if Date.day_of_week(actual) == 1, do: floor(fee * 0.5), else: fee
        end
      end
    SOLUTION
  end
end
