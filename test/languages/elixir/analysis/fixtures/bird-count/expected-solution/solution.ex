defmodule BirdCount do
  def total([]), do: 0
  def total([head | tail]), do: head + total(tail)
end
