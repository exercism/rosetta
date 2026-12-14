defmodule FreelancerRates do
  def apply_discount(before_discount, discount), do: before_discount * (1 - discount / 100)

  def monthly_rate(hourly_rate, discount) do
    ceil(apply_discount(hourly_rate * 8.0 * 22, discount))
  end

  def days_in_budget(budget, hourly_rate, discount) do
    Float.floor(budget / apply_discount(hourly_rate * 8.0, discount), 1)
  end
end
