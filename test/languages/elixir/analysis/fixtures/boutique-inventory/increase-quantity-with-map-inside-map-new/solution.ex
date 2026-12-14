defmodule BoutiqueInventory do
  def increase_quantity(item, count), do: Map.new(Enum.map(item, &{&1, count}))
end
