defmodule GottaSnatchEmAll do
  def boring_cards(collections) do
    collections |> Enum.reduce(&MapSet.intersection/2) |> MapSet.to_list()
  end
end
