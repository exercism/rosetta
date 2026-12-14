defmodule BoutiqueSuggestions do
  def get_combinations(tops, bottoms), do: tops |> zip(bottoms)
end
