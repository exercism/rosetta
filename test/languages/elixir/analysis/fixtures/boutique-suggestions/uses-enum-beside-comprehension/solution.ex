defmodule BoutiqueSuggestions do
  def get_combinations(tops, bottoms) do
    Enum.zip(for(top <- tops, do: top), bottoms)
  end
end
