defmodule Maths do
  @type total :: integer

  @spec add(integer, integer) :: total
  def add(left, right), do: left + right
end
