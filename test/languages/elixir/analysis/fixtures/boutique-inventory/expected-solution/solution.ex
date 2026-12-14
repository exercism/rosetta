defmodule BoutiqueInventory do
  def sort_by_price(inventory), do: Enum.sort_by(inventory, & &1.price)

  def with_missing_price(inventory), do: Enum.filter(inventory, &is_nil(&1.price))

  def update_names(inventory, old_word, new_word) do
    Enum.map(inventory, &rename(&1, old_word, new_word))
  end

  def increase_quantity(item, count) do
    Map.update!(item, :quantity_by_size, &grow(&1, count))
  end

  def total_quantity(item) do
    Enum.reduce(item.quantity_by_size, 0, fn {_, quantity}, sum -> quantity + sum end)
  end

  defp rename(item, old_word, new_word) do
    %{item | name: String.replace(item.name, old_word, new_word)}
  end

  defp grow(sizes, count) do
    Enum.into(sizes, %{}, fn {size, quantity} -> {size, quantity + count} end)
  end
end
