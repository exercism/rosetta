defmodule Strain do
  def keep(list, fun), do: Enum.filter(list, fun)
end
