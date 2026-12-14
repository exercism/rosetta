defmodule GottaSnatchEmAll do
  def trade_card(your_card, their_card, collection) do
    {MapSet.member?(collection, your_card),
     collection |> List.delete(your_card) |> MapSet.put(their_card)}
  end
end
