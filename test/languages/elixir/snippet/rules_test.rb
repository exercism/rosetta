require "test_helper"

class ElixirSnippetRulesTest < RosettaTest
  track "elixir"

  def test_collapses_blank_lines_around_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        def one, do: 1

        # The next number

        def two, do: 2
      end
    SOLUTION
      defmodule Maths do
        def one, do: 1

        def two, do: 2
      end
    SNIPPET
  end

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        def one, do: 1



        def two, do: 2
      end
    SOLUTION
      defmodule Maths do
        def one, do: 1

        def two, do: 2
      end
    SNIPPET
  end

  def test_drops_blank_line_after_moduledoc_heredoc
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      defmodule TwoFer do
        @moduledoc """
        Says two-fer
        """

        import String

        # The answer
        def two_fer(name \\ "you"), do: "One for #{name}, one for me."
      end
    SOLUTION
      defmodule TwoFer do
        import String

        def two_fer(name \\ "you"), do: "One for #{name}, one for me."
      end
    SNIPPET
  end

  def test_drops_blank_line_after_removed_doc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @moduledoc "Simple maths"

        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      defmodule Greeter do
        def greet(name), do: "You're #1, #{name}"
      end
    SOLUTION
      defmodule Greeter do
        def greet(name), do: "You're #1, #{name}"
      end
    SNIPPET
  end

  def test_keeps_imports_above_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import Bitwise

      defmodule Maths do
        def double(number), do: number <<< 1
      end
    SOLUTION
      import Bitwise

      defmodule Maths do
        def double(number), do: number <<< 1
      end
    SNIPPET
  end

  def test_keeps_imports_and_aliases
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        import Bitwise
        alias Maths.Fraction
        require Logger

        def double(number), do: number <<< 1
      end
    SOLUTION
      defmodule Maths do
        import Bitwise
        alias Maths.Fraction
        require Logger

        def double(number), do: number <<< 1
      end
    SNIPPET
  end

  def test_keeps_one_blank_line_where_a_removed_doc_had_blank_lines_around_it
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        def one, do: 1

        @doc "Two"

        def two, do: 2
      end
    SOLUTION
      defmodule Maths do
        def one, do: 1

        def two, do: 2
      end
    SNIPPET
  end

  def test_keeps_specs_and_types
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @type total :: integer

        @spec add(integer, integer) :: total
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        @type total :: integer

        @spec add(integer, integer) :: total
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        def add(left, right), do: left + right # The sum
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        # Adds two numbers
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_doc_false
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @doc false
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_doc_heredoc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @doc """
        Adds two numbers
        """
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_doc_sigil
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @doc ~s(Adds two "numbers")
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_doc_with_brackets
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @doc("Adds two numbers")
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_doc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @doc "Adds two numbers"
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_moduledoc_false
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @moduledoc false
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_moduledoc_heredoc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @moduledoc """
        Simple maths
        """
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_moduledoc_sigil
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @moduledoc ~s[Simple "maths"]
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_moduledoc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @moduledoc "Simple maths"
        def add(left, right), do: left + right
      end
    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_removes_typedoc_heredoc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @typedoc """
        The sum of two numbers
        """
        @type total :: integer
      end
    SOLUTION
      defmodule Maths do
        @type total :: integer
      end
    SNIPPET
  end

  def test_removes_typedoc_sigil
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @typedoc ~S|The "sum" of two numbers|
        @type total :: integer
      end
    SOLUTION
      defmodule Maths do
        @type total :: integer
      end
    SNIPPET
  end

  def test_removes_typedoc
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Maths do
        @typedoc "The sum of two numbers"
        @type total :: integer
      end
    SOLUTION
      defmodule Maths do
        @type total :: integer
      end
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      defmodule Maths do
        def add(left, right), do: left + right
      end


    SOLUTION
      defmodule Maths do
        def add(left, right), do: left + right
      end
    SNIPPET
  end

  def test_boutique_inventory_with_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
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
    SOLUTION
      defmodule BoutiqueInventory do
        @type item :: %{name: String.t(), price: number() | nil, quantity_by_size: map()}

        def sort_by_price(inventory) do
          Enum.sort_by(inventory, & &1.price)
        end

        def with_missing_price(inventory) do
          Enum.filter(inventory, &is_nil(&1.price))
        end

        def update_names(inventory, old_word, new_word) do
          Enum.map(inventory, fn item ->
            %{item | name: String.replace(item.name, old_word, new_word)}
          end)
    SNIPPET
  end

  def test_lasagna_with_docs_and_specs
    assert_snippet <<~SOLUTION, <<~SNIPPET
      defmodule Lasagna do
        @moduledoc """
        Functions for cooking Lucian's lasagna.

        Every time is in minutes.
        """

        @minutes_per_layer 2

        @doc "The number of minutes the lasagna should be in the oven."
        @spec expected_minutes_in_oven() :: pos_integer()
        def expected_minutes_in_oven, do: 40

        @doc """
        The minutes left in the oven, given the minutes it has already been in.
        """
        @spec remaining_minutes_in_oven(non_neg_integer()) :: integer()
        def remaining_minutes_in_oven(minutes) do
          expected_minutes_in_oven() - minutes
        end


        @doc ~S"""
        The minutes needed to prepare the layers.
        """
        @spec preparation_time_in_minutes(pos_integer()) :: pos_integer()
        def preparation_time_in_minutes(layers), do: layers * @minutes_per_layer

        @doc false
        def total_time_in_minutes(layers, minutes) do
          preparation_time_in_minutes(layers) + minutes
        end

        def alarm, do: "Ding!"
      end
    SOLUTION
      defmodule Lasagna do
        @minutes_per_layer 2

        @spec expected_minutes_in_oven() :: pos_integer()
        def expected_minutes_in_oven, do: 40

        @spec remaining_minutes_in_oven(non_neg_integer()) :: integer()
        def remaining_minutes_in_oven(minutes) do
          expected_minutes_in_oven() - minutes
        end

        @spec preparation_time_in_minutes(pos_integer()) :: pos_integer()
        def preparation_time_in_minutes(layers), do: layers * @minutes_per_layer

        def total_time_in_minutes(layers, minutes) do
    SNIPPET
  end

  def test_take_a_number_with_a_process
    assert_snippet <<~SOLUTION, <<~SNIPPET


      defmodule TakeANumber do
        @moduledoc ~S"""
        A machine that hands out numbers, one at a time.
        """
        alias __MODULE__, as: Machine

        @doc "Starts the machine, which hands out 1 first."
        def start() do
          spawn(fn -> Machine.loop(0) end)
        end



        @doc false
        def loop(state) do
          receive do
            {:report_state, sender_pid} ->
              send(sender_pid, state)
              loop(state)

            {:take_a_number, sender_pid} ->
              send(sender_pid, state + 1)
              loop(state + 1)

            :stop ->
              nil

            _ ->
              loop(state)
          end
        end
      end


    SOLUTION
      defmodule TakeANumber do
        alias __MODULE__, as: Machine

        def start() do
          spawn(fn -> Machine.loop(0) end)
        end

        def loop(state) do
          receive do
            {:report_state, sender_pid} ->
              send(sender_pid, state)
              loop(state)

            {:take_a_number, sender_pid} ->
              send(sender_pid, state + 1)
    SNIPPET
  end
end
