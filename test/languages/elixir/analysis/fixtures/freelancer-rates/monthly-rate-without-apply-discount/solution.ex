defmodule FreelancerRates do
  def monthly_rate(hourly_rate, discount) do
    ceil(hourly_rate * 8.0 * 22 * (1 - discount / 100))
  end
end
