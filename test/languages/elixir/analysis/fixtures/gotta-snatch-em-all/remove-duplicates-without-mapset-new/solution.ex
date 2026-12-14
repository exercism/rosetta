defmodule GottaSnatchEmAll do
  def remove_duplicates(cards), do: cards |> Enum.dedup() |> Enum.sort()
end
