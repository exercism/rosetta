require "test_helper"

class ElixirFreelancerRatesAnalysisTest < RosettaTest
  track "elixir"
  exercise "freelancer-rates"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule FreelancerRates do
        def apply_discount(before_discount, discount), do: before_discount * (1 - discount / 100)

        def monthly_rate(hourly_rate, discount) do
          ceil(apply_discount(hourly_rate * 8.0 * 22, discount))
        end

        def days_in_budget(budget, hourly_rate, discount) do
          Float.floor(budget / apply_discount(hourly_rate * 8.0, discount), 1)
        end
      end
    SOLUTION
  end

  def test_monthly_rate_without_apply_discount
    assert_comments ["elixir.freelancer-rates.apply_discount_function_reuse (actionable)"], <<~SOLUTION
      defmodule FreelancerRates do
        def monthly_rate(hourly_rate, discount) do
          ceil(hourly_rate * 8.0 * 22 * (1 - discount / 100))
        end
      end
    SOLUTION
  end
end
