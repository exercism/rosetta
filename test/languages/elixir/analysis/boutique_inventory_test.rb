require "test_helper"

class ElixirBoutiqueInventoryAnalysisTest < RosettaTest
  track "elixir"
  exercise "boutique-inventory"

  def test_allows_increase_quantity_with_map_new
    assert_comments [], <<~SOLUTION
      defmodule BoutiqueInventory do
        def increase_quantity(item, count), do: Map.new(item, &{&1, count})
      end
    SOLUTION
  end

  def test_allows_with_missing_price_with_reject
    assert_comments [], <<~SOLUTION
      defmodule BoutiqueInventory do
        def with_missing_price(inventory), do: Enum.reject(inventory, & &1.price)
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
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
    SOLUTION
  end

  def test_increase_quantity_with_map_inside_map_new
    assert_comments ["elixir.boutique-inventory.increase_quantity_best_function_choice (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def increase_quantity(item, count), do: Map.new(Enum.map(item, &{&1, count}))
      end
    SOLUTION
  end

  def test_increase_quantity_with_map
    assert_comments ["elixir.boutique-inventory.increase_quantity_best_function_choice (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def increase_quantity(item, count), do: Enum.map(item, &{&1, count})
      end
    SOLUTION
  end

  def test_sort_by_price_with_sort
    assert_comments ["elixir.boutique-inventory.use_enum_sort_by (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def sort_by_price(inventory), do: Enum.sort(inventory, &(&1.price <= &2.price))
      end
    SOLUTION
  end

  def test_total_quantity_with_sum
    assert_comments ["elixir.boutique-inventory.use_enum_reduce (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def total_quantity(item), do: Enum.sum(Map.values(item.quantity_by_size))
      end
    SOLUTION
  end

  def test_update_names_with_comprehension
    assert_comments ["elixir.boutique-inventory.use_enum_map (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def update_names(inventory, old_word, new_word) do
          for item <- inventory, do: rename(item, old_word, new_word)
        end
      end
    SOLUTION
  end

  def test_with_missing_price_with_comprehension
    assert_comments ["elixir.boutique-inventory.use_enum_filter_or_enum_reject (essential)"], <<~SOLUTION
      defmodule BoutiqueInventory do
        def with_missing_price(inventory) do
          for item <- inventory, is_nil(item.price), do: item
        end
      end
    SOLUTION
  end
end
