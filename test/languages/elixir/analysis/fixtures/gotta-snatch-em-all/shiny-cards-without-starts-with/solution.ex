defmodule GottaSnatchEmAll do
  def split_shiny_cards(cards), do: cards |> Enum.sort() |> Enum.split_with(&shiny?/1)
end
