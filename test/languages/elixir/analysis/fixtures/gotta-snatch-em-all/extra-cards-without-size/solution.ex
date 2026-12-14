defmodule GottaSnatchEmAll do
  def extra_cards(yours, theirs), do: yours |> MapSet.difference(theirs) |> Enum.count()
end
