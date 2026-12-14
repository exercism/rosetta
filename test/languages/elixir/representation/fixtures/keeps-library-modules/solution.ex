defmodule Shop do
  def names(items), do: Enum.map(items, &String.upcase/1)
  def price(item), do: Shop.Prices.find(item)
end
