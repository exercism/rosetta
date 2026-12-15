defmodule BoutiqueInventory do
  @moduledoc false

  # TODO: ask about items with no price
  @typedoc "An item in the boutique's inventory."
  @type item :: %{name: String.t(), price: number() | nil, quantity_by_size: map()}

  def sort_by_price(inventory) do
    Enum.sort_by(inventory, & &1.price) # the cheapest first
  end

  def with_missing_price(inventory) do
    # Items without a price can't be sold yet.
    Enum.filter(inventory, &is_nil(&1.price))
  end

  def update_names(inventory, old_word, new_word) do
    Enum.map(inventory, fn item ->
      %{item | name: String.replace(item.name, old_word, new_word)}
    end)
  end

  def increase_quantity(item, count) do
    quantities = Map.new(item.quantity_by_size, fn {size, quantity} -> {size, quantity + count} end)
    %{item | quantity_by_size: quantities}
  end

  def total_quantity(item) do
    # "#" in a string is not a comment
    Enum.reduce(item.quantity_by_size, 0, fn {_size, quantity}, total -> total + quantity end)
  end
end
