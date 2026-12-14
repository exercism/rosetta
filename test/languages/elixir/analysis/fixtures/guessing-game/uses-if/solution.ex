defmodule GuessingGame do
  def compare(secret_number, guess \\ :no_guess) when is_integer(secret_number) do
    if guess > secret_number, do: "Too high", else: "Too low"
  end
end
