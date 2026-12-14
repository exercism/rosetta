defmodule Greeter do
  def total(numbers), do: Enum.reduce(numbers, 0, &add(&1, &2))
  defp add(left, right), do: left + right
end
