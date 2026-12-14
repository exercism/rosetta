defmodule BoutiqueInventory do
  def with_missing_price(inventory), do: Enum.reject(inventory, & &1.price)
end
