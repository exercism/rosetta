defmodule GottaSnatchEmAll do
  def add_card(card, collection) do
    {MapSet.member?(collection, card), MapSet.put(collection, card)}
  end

  def trade_card(your_card, their_card, collection) do
    {MapSet.member?(collection, your_card),
     collection |> MapSet.delete(your_card) |> MapSet.put(their_card)}
  end

  def remove_duplicates(cards), do: cards |> MapSet.new() |> MapSet.to_list() |> Enum.sort()

  def extra_cards(yours, theirs), do: yours |> MapSet.difference(theirs) |> MapSet.size()

  def boring_cards(collections) do
    collections |> Enum.reduce(&MapSet.intersection/2) |> MapSet.to_list() |> Enum.sort()
  end

  def total_cards(collections) do
    collections |> Enum.reduce(MapSet.new(), &MapSet.union/2) |> MapSet.size()
  end

  def split_shiny_cards(cards) do
    cards |> Enum.split_with(&String.starts_with?(&1, "Shiny")) |> sort()
  end

  defp sort({shiny, plain}), do: {Enum.sort(shiny), Enum.sort(plain)}
end
