require "test_helper"

class ElixirRepresentationNamesTest < RosettaTest
  track "elixir"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Maths do
        @limit 10
        def add(left, right), do: min(left + right, @limit)
      end
    SOLUTION
      defmodule Calculator do
        @max 10
        def sum(a, b), do: min(a + b, @max)
      end
    SAME
  end

  def test_keeps_attributes_that_are_never_read
    assert_renames <<~SOLUTION, %w[Shop full? items]
      defmodule Shop do
        @limit 3
        def full?(items), do: length(items) == 3
      end
    SOLUTION
  end

  def test_keeps_callback_names
    assert_renames <<~SOLUTION, %w[Shape]
      defmodule Shape do
        @callback area(shape :: term) :: number
        @macrocallback sides(shape :: term) :: Macro.t()
        @optional_callbacks sides: 1
      end
    SOLUTION
  end

  def test_keeps_elixirs_own_attributes
    assert_renames <<~SOLUTION, %w[Counter area size]
      defmodule Counter do
        @behaviour Shape
        @compile {:inline, area: 1}
        @dialyzer {:nowarn_function, area: 1}

        @impl true
        @deprecated "Use size/1"
        def area(size), do: size
      end
    SOLUTION
  end

  def test_keeps_library_function_captures
    assert_renames <<~SOLUTION, %w[]
      [
        &is_integer/1,
        &Kernel.is_integer/1,
        &+/2,
        &Kernel.+/2
      ]
    SOLUTION
  end

  def test_keeps_library_modules
    assert_renames <<~SOLUTION, %w[Shop names items price item]
      defmodule Shop do
        def names(items), do: Enum.map(items, &String.upcase/1)
        def price(item), do: Shop.Prices.find(item)
      end
    SOLUTION
  end

  def test_keeps_library_protocols
    assert_renames <<~'SOLUTION', %w[to_string number]
      defimpl String.Chars, for: Integer do
        def to_string(number), do: "Number #{number}"
      end
    SOLUTION
  end

  def test_keeps_library_structs
    assert_renames <<~SOLUTION, %w[midnight]
      def midnight, do: %Time{hour: 0, minute: 0, second: 0}
    SOLUTION
  end

  def test_keeps_names_that_a_pattern_only_reads
    assert_renames <<~'SOLUTION', %w[split text first]
      def split(text \\ default) do
        <<first::binary>> = text
        ^expected = first
        _ = other
      end
    SOLUTION
  end

  def test_keeps_names_that_are_never_defined
    assert_renames <<~SOLUTION, %w[start name]
      def start(name), do: registry.(name, :counter)
    SOLUTION
  end

  def test_keeps_names_used_only_in_specs
    assert_renames <<~SOLUTION, %w[Shop swap a b]
      defmodule Shop do
        @spec swap(left :: item, other) :: {other, item} when item: var, other: var
        def swap(a, b), do: {b, a}
      end
    SOLUTION
  end

  def test_keeps_special_variables
    assert_renames <<~SOLUTION, %w[Maths place caller]
      defmodule Maths do
        def place, do: {__MODULE__, __DIR__, __ENV__}
        defmacro caller(_), do: {__CALLER__, __STACKTRACE__}
      end
    SOLUTION
  end

  def test_keeps_the_names_of_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def wheels(car), do: %{doors: car.doors, wheels: 4}
    SOLUTION
      def wheels(car), do: %{doors: car.seats, wheels: 4}
    DIFFERENT
  end

  def test_keeps_the_short_name_of_an_alias
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defmodule Maths do
        alias Numbers.Fraction
        def half, do: Fraction.new(1, 2)
      end
    SOLUTION
      defmodule Maths do
        def half, do: Numbers.Fraction.new(1, 2)
      end
    DIFFERENT
  end

  def test_keeps_types_with_parameters
    assert_renames <<~SOLUTION, %w[Shop]
      defmodule Shop do
        @type pair(item) :: {item, item}
      end
    SOLUTION
  end

  def test_renames_attributes_that_are_read
    assert_renames <<~SOLUTION, %w[Shop full? items limit]
      defmodule Shop do
        @limit 3
        def full?(items), do: length(items) == @limit
      end
    SOLUTION
  end

  def test_renames_field_with_the_name_of_a_variable
    assert_renames <<~SOLUTION, %w[tick clock minute]
      def tick(clock) do
        minute = clock.minute + 1
        %{clock | minute: minute}
      end
    SOLUTION
  end

  def test_renames_function_captures
    assert_renames <<~SOLUTION, %w[Maths double number double_each numbers double_all]
      defmodule Maths do
        def double(number), do: number * 2
        def double_all(numbers), do: Enum.map(numbers, &double/1)
        def double_each(numbers), do: Enum.map(numbers, &Maths.double/1)
      end
    SOLUTION
  end

  def test_renames_functions
    assert_renames <<~'SOLUTION', %w[Greeter greet_all names name greet hello greet_world]
      defmodule Greeter do
        def greet(name), do: hello(name)
        def greet_all(names), do: Enum.map(names, fn name -> Greeter.greet(name) end)
        def greet_world, do: __MODULE__.greet("world")
        defp hello(name), do: "Hello, #{name}"
      end
    SOLUTION
  end

  def test_renames_library_names_defined_in_the_solution
    assert_renames <<~SOLUTION, %w[Lists reverse list]
      defmodule Lists do
        def reverse(list), do: Enum.reverse(list)
      end
    SOLUTION
  end

  def test_renames_macros_and_guards
    assert_renames <<~SOLUTION, %w[Maths even? number is_odd is_even double triple]
      defmodule Maths do
        defguard is_even(number) when rem(number, 2) == 0
        defguardp is_odd(number) when rem(number, 2) == 1
        defmacro double(number), do: number
        defmacrop triple(number), do: number

        def even?(number) when is_even(number), do: true
        def even?(number) when is_odd(number), do: false
      end
    SOLUTION
  end

  def test_renames_modules
    assert_renames <<~SOLUTION, %w[Shop Counter twice count]
      defmodule Shop.Counter do
        def count, do: 1
        def twice, do: Shop.Counter.count() * 2
      end
    SOLUTION
  end

  def test_renames_nested_modules
    assert_renames <<~SOLUTION, %w[Shop total Counter count]
      defmodule Shop do
        defmodule Counter do
          def count, do: 1
        end

        def total, do: Shop.Counter.count()
      end
    SOLUTION
  end

  def test_renames_protocols
    assert_renames <<~SOLUTION, %w[Shape area shape]
      defprotocol Shape do
        def area(shape)
      end
    SOLUTION
  end

  def test_renames_structs
    assert_renames <<~SOLUTION, %w[Car repaint car new color]
      defmodule Car do
        defstruct [:wheels, :color]

        def new(color), do: %__MODULE__{wheels: 4, color: color}
        def repaint(car), do: %Car{car | color: "red"}
      end
    SOLUTION
  end

  def test_renames_types
    assert_renames <<~SOLUTION, %w[Shop total items item price name]
      defmodule Shop do
        @type price :: integer
        @typep name :: String.t()
        @opaque item :: {name, price}

        @spec total([item, ...]) :: price
        def total(items), do: length(items)
      end
    SOLUTION
  end

  def test_renames_variables_in_matches_and_functions
    assert_renames <<~SOLUTION, %w[first_total orders order price]
      def first_total(orders) do
        {:ok, order} = Enum.fetch(orders, 0)
        Enum.map(order, fn {_, price} -> price end)
      end
    SOLUTION
  end

  def test_renames_variables
    assert_renames <<~SOLUTION, %w[Maths total first rest _ignored start fun sum others number]
      defmodule Maths do
        def total([first | rest], {_ignored, start}, fun) do
          sum = fun.(first) + start

          case rest do
            [] -> sum
            others -> for number <- others, do: number + sum
          end
        end
      end
    SOLUTION
  end
end
