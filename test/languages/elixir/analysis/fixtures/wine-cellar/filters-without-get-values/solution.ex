defmodule WineCellar do
  def filter(cellar, color) do
    for {^color, wine} <- cellar, do: wine
  end
end
