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
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          @limit 3
        end
      SOLUTION
      placeholders: %w[Shop],
      unchanged: %w[limit]
    )
  end

  def test_keeps_callback_names
    assert_names(
      <<~SOLUTION,
        defmodule Shape do
          @callback area(term) :: number
          @macrocallback sides(term) :: Macro.t()
          @optional_callbacks sides: 1
        end
      SOLUTION
      placeholders: %w[Shape],
      unchanged: %w[area sides]
    )
  end

  def test_keeps_elixirs_own_attributes
    assert_names(
      <<~SOLUTION,
        defmodule Counter do
          @behaviour Shape
          @compile {:inline, size: 0}
          @dialyzer {:nowarn_function, size: 0}

          @impl true
          @deprecated "Use length/0"
          def size, do: 1
        end
      SOLUTION
      placeholders: %w[Counter size],
      unchanged: %w[behaviour compile dialyzer impl deprecated]
    )
  end

  def test_keeps_library_function_captures
    assert_names(
      <<~SOLUTION,
        [&is_integer/1, &Kernel.is_integer/1, &+/2, &Kernel.+/2]
      SOLUTION
      placeholders: %w[],
      unchanged: %w[is_integer Kernel +]
    )
  end

  def test_keeps_library_modules
    assert_names(
      <<~SOLUTION,
        def shout(text), do: String.upcase(text)
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[String upcase]
    )
  end

  def test_keeps_library_protocols
    assert_names(
      <<~SOLUTION,
        defimpl String.Chars, for: Integer do
          def to_string(number), do: Integer.to_string(number)
        end
      SOLUTION
      placeholders: %w[to_string number],
      unchanged: %w[String Chars Integer]
    )
  end

  def test_keeps_library_structs
    assert_names(
      <<~SOLUTION,
        def midnight, do: %Time{hour: 0}
      SOLUTION
      placeholders: %w[midnight],
      unchanged: %w[Time]
    )
  end

  def test_keeps_names_that_a_pattern_only_reads
    assert_names(
      <<~'SOLUTION',
        def split(text \\ default) do
          <<first::binary>> = text
          ^expected = first
          _ = other
        end
      SOLUTION
      placeholders: %w[split text first],
      unchanged: %w[default expected other]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        def start(name), do: registry.(name)
      SOLUTION
      placeholders: %w[start name],
      unchanged: %w[registry]
    )
  end

  def test_keeps_names_used_only_in_specs
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          @spec swap(left :: item, other) :: {other, item} when item: var, other: var
          def swap(a, b), do: {b, a}
        end
      SOLUTION
      placeholders: %w[Shop swap a b],
      unchanged: %w[left item other]
    )
  end

  def test_keeps_special_variables
    assert_names(
      <<~SOLUTION,
        defmodule Maths do
          def place, do: {__MODULE__, __DIR__, __ENV__}
          defmacro caller(_), do: {__CALLER__, __STACKTRACE__}
        end
      SOLUTION
      placeholders: %w[Maths place caller],
      unchanged: %w[__MODULE__ __DIR__ __ENV__ __CALLER__ __STACKTRACE__]
    )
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
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          @type pair(item) :: {item, item}
        end
      SOLUTION
      placeholders: %w[Shop],
      unchanged: %w[pair item]
    )
  end

  def test_renames_attributes_that_are_read
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          @limit 3
          def max_items, do: @limit
        end
      SOLUTION
      placeholders: %w[Shop max_items limit],
      unchanged: %w[]
    )
  end

  def test_renames_a_field_with_the_name_of_a_variable
    assert_names(
      <<~SOLUTION,
        def tick(clock) do
          minute = 1
          clock.minute + minute
        end
      SOLUTION
      placeholders: %w[tick clock minute],
      unchanged: %w[]
    )
  end

  def test_renames_function_captures
    assert_names(
      <<~SOLUTION,
        defmodule Maths do
          def double(number), do: number * 2
          def doubler, do: &double/1
          def qualified_doubler, do: &Maths.double/1
        end
      SOLUTION
      placeholders: %w[Maths double number qualified_doubler doubler],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        defmodule Greeter do
          def greet(name), do: hello(name)
          def greet_world, do: __MODULE__.greet("world")
          def greet_me, do: Greeter.greet("me")
          defp hello(name), do: name
        end
      SOLUTION
      placeholders: %w[Greeter greet name hello greet_me greet_world],
      unchanged: %w[]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        defmodule Lists do
          def reverse(list), do: Enum.reverse(list)
        end
      SOLUTION
      placeholders: %w[Lists reverse list],
      unchanged: %w[]
    )
  end

  def test_renames_macros_and_guards
    assert_names(
      <<~SOLUTION,
        defmodule Maths do
          defguard is_even(number) when rem(number, 2) == 0
          defguardp is_odd(number) when rem(number, 2) == 1
          defmacro double(number), do: number
          defmacrop triple(number), do: number
        end
      SOLUTION
      placeholders: %w[Maths is_even number is_odd double triple],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        defmodule Shop.Counter do
          def count, do: 1
          def twice, do: Shop.Counter.count() * 2
        end
      SOLUTION
      placeholders: %w[Shop Counter twice count],
      unchanged: %w[]
    )
  end

  def test_renames_nested_modules
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          defmodule Counter do
          end

          def counter, do: Shop.Counter
        end
      SOLUTION
      placeholders: %w[Shop counter Counter],
      unchanged: %w[]
    )
  end

  def test_renames_protocols
    assert_names(
      <<~SOLUTION,
        defprotocol Shape do
          def area(shape)
        end
      SOLUTION
      placeholders: %w[Shape area shape],
      unchanged: %w[]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        defmodule Car do
          defstruct [:wheels]
          def new, do: %Car{wheels: 4}
        end
      SOLUTION
      placeholders: %w[Car new],
      unchanged: %w[]
    )
  end

  def test_renames_types
    assert_names(
      <<~SOLUTION,
        defmodule Shop do
          @type price :: integer
          @typep name :: atom
          @opaque item :: {name, price}
        end
      SOLUTION
      placeholders: %w[Shop item name price],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_matches_and_functions
    assert_names(
      <<~SOLUTION,
        def first(orders) do
          {:ok, order} = Enum.fetch(orders, 0)
          Enum.map(order, fn {_, price} -> price end)
        end
      SOLUTION
      placeholders: %w[first orders order price],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        def total([first | rest], {_ignored, start}, fun) do
          sum = fun.(first) + start

          case rest do
            [] -> sum
            others -> for number <- others, do: number + sum
          end
        end
      SOLUTION
      placeholders: %w[total first rest _ignored start fun sum others number],
      unchanged: %w[]
    )
  end
end
