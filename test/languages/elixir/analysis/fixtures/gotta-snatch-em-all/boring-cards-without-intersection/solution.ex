defmodule GottaSnatchEmAll do
  def boring_cards(collections), do: collections |> Enum.reduce(&keep/2) |> Enum.sort()
end
