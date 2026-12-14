defmodule BoutiqueInventory do
  def update_names(inventory, old_word, new_word) do
    for item <- inventory, do: rename(item, old_word, new_word)
  end
end
