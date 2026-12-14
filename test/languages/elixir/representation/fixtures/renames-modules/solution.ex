defmodule Shop.Counter do
  def count, do: 1
  def twice, do: Shop.Counter.count() * 2
end
