defmodule GottaSnatchEmAll do
  def total_cards([first, second]), do: first |> MapSet.union(second) |> MapSet.size()
end
