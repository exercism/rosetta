defmodule BoutiqueInventory do
  def increase_quantity(item, count), do: Enum.map(item, &{&1, count})
end
