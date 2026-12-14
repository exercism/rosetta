defmodule WineCellar do
  def filter(cellar, color), do: Keyword.get_values(cellar, color)
end
