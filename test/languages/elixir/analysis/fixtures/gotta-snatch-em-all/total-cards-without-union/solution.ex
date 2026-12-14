defmodule GottaSnatchEmAll do
  def total_cards(collections), do: collections |> Enum.reduce(&join/2) |> MapSet.size()
end
