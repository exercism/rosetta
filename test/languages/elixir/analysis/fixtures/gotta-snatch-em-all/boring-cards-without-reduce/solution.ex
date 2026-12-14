defmodule GottaSnatchEmAll do
  def boring_cards([first, second]), do: first |> MapSet.intersection(second) |> Enum.sort()
end
