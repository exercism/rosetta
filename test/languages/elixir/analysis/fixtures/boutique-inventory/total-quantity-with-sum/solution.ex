defmodule BoutiqueInventory do
  def total_quantity(item), do: Enum.sum(Map.values(item.quantity_by_size))
end
