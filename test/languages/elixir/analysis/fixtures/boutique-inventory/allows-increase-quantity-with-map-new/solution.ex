defmodule BoutiqueInventory do
  def increase_quantity(item, count), do: Map.new(item, &{&1, count})
end
