defmodule GottaSnatchEmAll do
  def remove_duplicates(cards), do: cards |> MapSet.new() |> MapSet.to_list()
end
