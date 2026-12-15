require "test_helper"

class ElixirRepresentationOrderTest < RosettaTest
  track "elixir"

  def test_joins_files_in_any_order
    solution = { "lib/car.ex" => <<~CAR, "lib/shop.ex" => <<~SHOP }
      defmodule Car do
        def wheels, do: 4
      end
    CAR
      defmodule Shop do
        def total(items), do: Enum.sum(items)
      end
    SHOP
    same = { "lib/basket.ex" => <<~BASKET, "lib/vehicle.ex" => <<~VEHICLE }
      defmodule Shop do
        def total(items), do: Enum.sum(items)
      end
    BASKET
      defmodule Car do
        def wheels, do: 4
      end
    VEHICLE
    assert_same_representation solution, same
  end

  def test_keeps_each_spec_with_its_function
    solution = <<~SOLUTION
      defmodule Maths do
        @spec one() :: integer
        def one, do: 1
        def two, do: 2
      end
    SOLUTION
    assert_same_representation solution, <<~SAME
      defmodule Maths do
        def two, do: 2
        @spec one() :: integer
        def one, do: 1
      end
    SAME
    refute_same_representation solution, <<~DIFFERENT
      defmodule Maths do
        def one, do: 1
        @spec two() :: integer
        def two, do: 2
      end
    DIFFERENT
  end

  def test_keeps_the_order_of_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      options = [wheels: 4, color: "red"]
    SOLUTION
      options = [color: "red", wheels: 4]
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greet(name) do
        IO.puts("Hello")
        IO.puts(name)
      end
    SOLUTION
      def greet(name) do
        IO.puts(name)
        IO.puts("Hello")
      end
    DIFFERENT
  end

  def test_sorts_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Maths do
        def double(number), do: number * 2
        def zero, do: 0
      end
    SOLUTION
      defmodule Maths do
        def zero, do: 0
        def double(number), do: number * 2
      end
    SAME
  end

  def test_sorts_map_updates
    assert_same_representation <<~SOLUTION, <<~SAME
      def repaint(car), do: %{car | wheels: 4, color: "red"}
    SOLUTION
      def repaint(car), do: %{car | color: "red", wheels: 4}
    SAME
  end

  def test_sorts_maps_with_string_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      def new(color), do: %{"wheels" => 4, "color" => color}
    SOLUTION
      def new(color), do: %{"color" => color, "wheels" => 4}
    SAME
  end

  def test_sorts_maps
    assert_same_representation <<~SOLUTION, <<~SAME
      def new(color), do: %{wheels: 4, color: color}
    SOLUTION
      def new(color), do: %{color: color, wheels: 4}
    SAME
  end

  def test_sorts_structs
    assert_same_representation <<~SOLUTION, <<~SAME
      def new(color), do: %Car{wheels: 4, color: color}
    SOLUTION
      def new(color), do: %Car{color: color, wheels: 4}
    SAME
  end

  def test_sorts_uses
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Counter do
        use GenServer
        use Agent
      end
    SOLUTION
      defmodule Counter do
        use Agent
        use GenServer
      end
    SAME
  end

  def test_sorts_without_looking_at_names
    assert_same_representation <<~SOLUTION, <<~SAME
      def count(first, second), do: %{first => 1, second => 2}
    SOLUTION
      def count(z, a), do: %{z => 1, a => 2}
    SAME
  end

  def test_treats_do_keywords_in_any_order
    assert_same_representation <<~SOLUTION, <<~SAME
      def size(number), do: if(number > 9, else: :small, do: :big)
    SOLUTION
      def size(number), do: if(number > 9, do: :big, else: :small)
    SAME
  end
end
