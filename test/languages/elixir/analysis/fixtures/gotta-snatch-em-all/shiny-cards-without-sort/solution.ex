defmodule GottaSnatchEmAll do
  def split_shiny_cards(cards) do
    Enum.split_with(cards, &String.starts_with?(&1, "Shiny"))
  end
end
