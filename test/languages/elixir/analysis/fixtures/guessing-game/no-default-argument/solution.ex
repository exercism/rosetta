defmodule GuessingGame do
  def compare(_), do: "Make a guess"
  def compare(secret_number, guess) when guess > secret_number, do: "Too high"
  def compare(_, _), do: "Too low"
end
