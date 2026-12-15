require "test_helper"

class ElixirGottaSnatchEmAllAnalysisTest < RosettaTest
  track "elixir"
  exercise "gotta-snatch-em-all"

  def test_add_card_without_put
    assert_comments ["elixir.gotta-snatch-em-all.add_card_use_mapset_member_and_put (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def add_card(card, collection), do: {MapSet.member?(collection, card), [card]}
      end
    SOLUTION
  end

  def test_boring_cards_without_intersection
    assert_comments ["elixir.gotta-snatch-em-all.boring_cards_use_mapset_intersection (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def boring_cards(collections), do: collections |> Enum.reduce(&keep/2) |> Enum.sort()
      end
    SOLUTION
  end

  def test_boring_cards_without_reduce
    assert_comments ["elixir.gotta-snatch-em-all.boring_cards_use_enum_reduce (actionable)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def boring_cards([first, second]), do: first |> MapSet.intersection(second) |> Enum.sort()
      end
    SOLUTION
  end

  def test_boring_cards_without_sort
    assert_comments ["elixir.gotta-snatch-em-all.boring_cards_use_enum_sort (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def boring_cards(collections) do
          collections |> Enum.reduce(&MapSet.intersection/2) |> MapSet.to_list()
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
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
    SOLUTION
  end

  def test_extra_cards_without_size
    assert_comments ["elixir.gotta-snatch-em-all.extra_cards_use_mapset_difference_and_size (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def extra_cards(yours, theirs), do: yours |> MapSet.difference(theirs) |> Enum.count()
      end
    SOLUTION
  end

  def test_remove_duplicates_with_uniq
    assert_comments ["elixir.gotta-snatch-em-all.remove_duplicates_do_not_use_enum_uniq (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def remove_duplicates(cards), do: cards |> MapSet.new() |> Enum.uniq() |> Enum.sort()
      end
    SOLUTION
  end

  def test_remove_duplicates_without_mapset_new
    assert_comments ["elixir.gotta-snatch-em-all.remove_duplicates_use_mapset_new (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def remove_duplicates(cards), do: cards |> Enum.dedup() |> Enum.sort()
      end
    SOLUTION
  end

  def test_remove_duplicates_without_sort
    assert_comments ["elixir.gotta-snatch-em-all.remove_duplicates_use_enum_sort (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def remove_duplicates(cards), do: cards |> MapSet.new() |> MapSet.to_list()
      end
    SOLUTION
  end

  def test_shiny_cards_without_sort
    assert_comments ["elixir.gotta-snatch-em-all.shiny_cards_use_enum_sort (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def split_shiny_cards(cards) do
          Enum.split_with(cards, &String.starts_with?(&1, "Shiny"))
        end
      end
    SOLUTION
  end

  def test_shiny_cards_without_starts_with
    assert_comments ["elixir.gotta-snatch-em-all.shiny_cards_use_string_starts_with (actionable)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def split_shiny_cards(cards), do: cards |> Enum.sort() |> Enum.split_with(&shiny?/1)
      end
    SOLUTION
  end

  def test_total_cards_without_reduce
    assert_comments ["elixir.gotta-snatch-em-all.total_cards_use_enum_reduce (actionable)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def total_cards([first, second]), do: first |> MapSet.union(second) |> MapSet.size()
      end
    SOLUTION
  end

  def test_total_cards_without_union
    assert_comments ["elixir.gotta-snatch-em-all.total_cards_use_mapset_union_and_size (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def total_cards(collections), do: collections |> Enum.reduce(&join/2) |> MapSet.size()
      end
    SOLUTION
  end

  def test_trade_card_without_delete
    assert_comments ["elixir.gotta-snatch-em-all.trade_card_use_mapset_member_put_and_delete (essential)"], <<~SOLUTION
      defmodule GottaSnatchEmAll do
        def trade_card(your_card, their_card, collection) do
          {MapSet.member?(collection, your_card),
           collection |> List.delete(your_card) |> MapSet.put(their_card)}
        end
      end
    SOLUTION
  end
end
