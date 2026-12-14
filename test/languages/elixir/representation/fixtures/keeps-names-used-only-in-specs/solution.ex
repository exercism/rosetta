defmodule Shop do
  @spec swap(left :: item, other) :: {other, item} when item: var, other: var
  def swap(a, b), do: {b, a}
end
