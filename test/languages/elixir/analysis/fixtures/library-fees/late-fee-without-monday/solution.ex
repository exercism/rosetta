defmodule LibraryFees do
  def calculate_late_fee(checkout, return, rate) do
    planned = checkout |> datetime_from_string() |> return_date()
    actual = datetime_from_string(return)
    fee = days_late(planned, actual) * rate
    if Date.day_of_week(actual) == 1, do: floor(fee * 0.5), else: fee
  end
end
