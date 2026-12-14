defmodule BoutiqueInventory do
  def with_missing_price(inventory) do
    for item <- inventory, is_nil(item.price), do: item
  end
end
