defmodule Strain do
  def keep([], _), do: []

  def keep([head | tail], fun) do
    if fun.(head), do: [head | keep(tail, fun)], else: keep(tail, fun)
  end
end
