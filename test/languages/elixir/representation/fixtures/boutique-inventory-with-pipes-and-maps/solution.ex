defmodule BoutiqueInventory do
  import Enum, only: [map: 2]

  def sort_by_price(inventory) do
    inventory
    |> Enum.sort_by(& &1.price, :asc)
  end

  def with_missing_price(inventory), do: Enum.filter(inventory, fn item -> item.price == nil end)

  def update_names(inventory, old_word, new_word) do
    map(inventory, fn item ->
      %{item | name: String.replace(item.name, old_word, new_word)}
    end)
  end

  def increase_quantity(%{quantity_by_size: sizes} = item, count) do
    new_sizes =
      sizes
      |> Enum.map(fn {size, quantity} -> {size, quantity + count} end)
      |> Map.new()

    %{item | quantity_by_size: new_sizes}
  end

  def total_quantity(item) do
    item.quantity_by_size
    |> Map.values()
    |> Enum.sum()
  end

  def new_item(name), do: %{price: nil, name: name, quantity_by_size: %{s: 0, m: 0, l: 0}}
end
