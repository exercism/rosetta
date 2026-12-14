defmodule GottaSnatchEmAll do
  def remove_duplicates(cards), do: cards |> MapSet.new() |> Enum.uniq() |> Enum.sort()
end
