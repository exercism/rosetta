defmodule BoutiqueInventory do
  def sort_by_price(inventory), do: Enum.sort(inventory, &(&1.price <= &2.price))
end
