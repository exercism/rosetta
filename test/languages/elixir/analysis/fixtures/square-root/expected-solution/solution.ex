defmodule SquareRoot do
  def calculate(radicand), do: search(radicand, 1)

  defp search(radicand, guess) when guess * guess >= radicand, do: guess
  defp search(radicand, guess), do: search(radicand, guess + 1)
end
