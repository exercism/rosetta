defmodule ListOps do
  def count([]), do: 0
  def count([_ | tail]), do: 1 + count(tail)
end
