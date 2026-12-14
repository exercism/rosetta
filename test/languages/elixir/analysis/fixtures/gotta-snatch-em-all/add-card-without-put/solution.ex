defmodule GottaSnatchEmAll do
  def add_card(card, collection), do: {MapSet.member?(collection, card), [card]}
end
