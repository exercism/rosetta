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
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        @limit 3
        def full?(items), do: length(items) == 3
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (binary_operator
                  (call length
                    (arguments PLACEHOLDER_3)) == 3)))
            (unary_operator @
              (call limit
                (arguments 3))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: full?
      PLACEHOLDER_3: items
    REPRESENTATION
  end

  def test_keeps_callback_names
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shape do
        @callback area(shape :: term) :: number
        @macrocallback sides(shape :: term) :: Macro.t()
        @optional_callbacks sides: 1
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (unary_operator @
              (call callback
                (arguments
                  (binary_operator
                    (call area
                      (arguments
                        (binary_operator shape :: term))) :: number))))
            (unary_operator @
              (call macrocallback
                (arguments
                  (binary_operator
                    (call sides
                      (arguments
                        (binary_operator shape :: term))) ::
                    (call
                      (dot
                        (aliases Macro) . t))))))
            (unary_operator @
              (call optional_callbacks
                (arguments
                  (list
                    (tuple :sides 1))))))))

      PLACEHOLDER_1: Shape
    REPRESENTATION
  end

  def test_keeps_elixirs_own_attributes
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Counter do
        @behaviour Shape
        @compile {:inline, area: 1}
        @dialyzer {:nowarn_function, area: 1}

        @impl true
        @deprecated "Use size/1"
        def area(size), do: size
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block PLACEHOLDER_3))
            (unary_operator @
              (call behaviour
                (arguments
                  (aliases Shape))))
            (unary_operator @
              (call compile
                (arguments
                  (tuple :inline
                    (list
                      (tuple :area 1))))))
            (unary_operator @
              (call deprecated
                (arguments "Use size/1"))
              (unary_operator @
                (call impl
                  (arguments
                    (boolean true)))))
            (unary_operator @
              (call dialyzer
                (arguments
                  (tuple :nowarn_function
                    (list
                      (tuple :area 1)))))))))

      PLACEHOLDER_1: Counter
      PLACEHOLDER_2: area
      PLACEHOLDER_3: size
    REPRESENTATION
  end

  def test_keeps_library_function_captures
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      [
        &is_integer/1,
        &Kernel.is_integer/1,
        &+/2,
        &Kernel.+/2
      ]
    SOLUTION
      (source
        (list
          (unary_operator &
            (binary_operator is_integer / 1))
          (unary_operator &
            (binary_operator
              (call
                (dot
                  (aliases Kernel) . is_integer)) / 1))
          (unary_operator &
            (binary_operator
              (operator_identifier +) / 2))
          (unary_operator &
            (binary_operator
              (call
                (dot
                  (aliases Kernel) .
                  (operator_identifier +))) / 2))))
    REPRESENTATION
  end

  def test_keeps_library_modules
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        def names(items), do: Enum.map(items, &String.upcase/1)
        def price(item), do: Shop.Prices.find(item)
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (call
                  (dot
                    (aliases Enum) . map)
                  (arguments PLACEHOLDER_3
                    (unary_operator &
                      (binary_operator
                        (call
                          (dot
                            (aliases String) . upcase)) / 1))))))
            (call def
              (arguments
                (function_head PLACEHOLDER_4
                  (arguments
                    (variable PLACEHOLDER_5))))
              (do_block
                (call
                  (dot
                    (aliases (alias PLACEHOLDER_1) Prices) . find)
                  (arguments PLACEHOLDER_5)))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: names
      PLACEHOLDER_3: items
      PLACEHOLDER_4: price
      PLACEHOLDER_5: item
    REPRESENTATION
  end

  def test_keeps_library_protocols
    assert_representation <<~'SOLUTION', <<~REPRESENTATION
      defimpl String.Chars, for: Integer do
        def to_string(number), do: "Number #{number}"
      end
    SOLUTION
      (source
        (call defimpl
          (arguments
            (aliases String Chars)
            (list
              (tuple :for
                (aliases Integer))))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_1
                  (arguments
                    (variable PLACEHOLDER_2))))
              (do_block
                (string "Number "
                  (interpolation PLACEHOLDER_2)))))))

      PLACEHOLDER_1: to_string
      PLACEHOLDER_2: number
    REPRESENTATION
  end

  def test_keeps_library_structs
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      def midnight, do: %Time{hour: 0, minute: 0, second: 0}
    SOLUTION
      (source
        (call def
          (arguments
            (function_head PLACEHOLDER_1))
          (do_block
            (map
              (struct
                (aliases Time))
              (map_content
                (tuple :hour 0)
                (tuple :minute 0)
                (tuple :second 0))))))

      PLACEHOLDER_1: midnight
    REPRESENTATION
  end

  def test_keeps_names_that_a_pattern_only_reads
    assert_representation <<~'SOLUTION', <<~'REPRESENTATION'
      def split(text \\ default) do
        <<first::binary>> = text
        ^expected = first
        _ = other
      end
    SOLUTION
      (source
        (call def
          (arguments
            (function_head PLACEHOLDER_1
              (arguments
                (binary_operator
                  (variable PLACEHOLDER_2) "\\\\" default))))
          (do_block
            (binary_operator
              (bitstring
                (binary_operator
                  (variable PLACEHOLDER_3) :: binary)) = PLACEHOLDER_2)
            (binary_operator
              (unary_operator ^ expected) = PLACEHOLDER_3)
            (binary_operator _ = other))))

      PLACEHOLDER_1: split
      PLACEHOLDER_2: text
      PLACEHOLDER_3: first
    REPRESENTATION
  end

  def test_keeps_names_that_are_never_defined
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      def start(name), do: registry.(name, :counter)
    SOLUTION
      (source
        (call def
          (arguments
            (function_head PLACEHOLDER_1
              (arguments
                (variable PLACEHOLDER_2))))
          (do_block
            (call
              (dot registry .)
              (arguments PLACEHOLDER_2 :counter)))))

      PLACEHOLDER_1: start
      PLACEHOLDER_2: name
    REPRESENTATION
  end

  def test_keeps_names_used_only_in_specs
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        @spec swap(left :: item, other) :: {other, item} when item: var, other: var
        def swap(a, b), do: {b, a}
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3)
                    (variable PLACEHOLDER_4))))
              (do_block
                (tuple PLACEHOLDER_4 PLACEHOLDER_3))
              (unary_operator @
                (call spec
                  (arguments
                    (binary_operator
                      (binary_operator
                        (call PLACEHOLDER_2
                          (arguments
                            (binary_operator left :: item) other)) ::
                        (tuple other item)) when
                      (list
                        (tuple :item var)
                        (tuple :other var))))))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: swap
      PLACEHOLDER_3: a
      PLACEHOLDER_4: b
    REPRESENTATION
  end

  def test_keeps_special_variables
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Maths do
        def place, do: {__MODULE__, __DIR__, __ENV__}
        defmacro caller(_), do: {__CALLER__, __STACKTRACE__}
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2))
              (do_block
                (tuple __MODULE__ __DIR__ __ENV__)))
            (call defmacro
              (arguments
                (function_head PLACEHOLDER_3
                  (arguments _)))
              (do_block
                (tuple __CALLER__ __STACKTRACE__))))))

      PLACEHOLDER_1: Maths
      PLACEHOLDER_2: place
      PLACEHOLDER_3: caller
    REPRESENTATION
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

  def test_renames_attributes_that_are_read
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        @limit 3
        def full?(items), do: length(items) == @limit
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (binary_operator
                  (call length
                    (arguments PLACEHOLDER_3)) ==
                  (attribute PLACEHOLDER_4))))
            (unary_operator @
              (call PLACEHOLDER_4
                (arguments 3))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: full?
      PLACEHOLDER_3: items
      PLACEHOLDER_4: limit
    REPRESENTATION
  end

  def test_renames_field_with_the_name_of_a_variable
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      def tick(clock) do
        minute = clock.minute + 1
        %{clock | minute: minute}
      end
    SOLUTION
      (source
        (call def
          (arguments
            (function_head PLACEHOLDER_1
              (arguments
                (variable PLACEHOLDER_2))))
          (do_block
            (binary_operator
              (variable PLACEHOLDER_3) =
              (binary_operator
                (call
                  (dot PLACEHOLDER_2 . PLACEHOLDER_3)) + 1))
            (map
              (map_content
                (binary_operator PLACEHOLDER_2 |
                  (map_update
                    (tuple :minute PLACEHOLDER_3))))))))

      PLACEHOLDER_1: tick
      PLACEHOLDER_2: clock
      PLACEHOLDER_3: minute
    REPRESENTATION
  end

  def test_renames_function_captures
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Maths do
        def double(number), do: number * 2
        def double_all(numbers), do: Enum.map(numbers, &double/1)
        def double_each(numbers), do: Enum.map(numbers, &Maths.double/1)
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (binary_operator PLACEHOLDER_3 * 2)))
            (call def
              (arguments
                (function_head PLACEHOLDER_4
                  (arguments
                    (variable PLACEHOLDER_5))))
              (do_block
                (call
                  (dot
                    (aliases Enum) . map)
                  (arguments PLACEHOLDER_5
                    (unary_operator &
                      (binary_operator
                        (call
                          (dot
                            (aliases (alias PLACEHOLDER_1)) . PLACEHOLDER_2)) / 1))))))
            (call def
              (arguments
                (function_head PLACEHOLDER_6
                  (arguments
                    (variable PLACEHOLDER_5))))
              (do_block
                (call
                  (dot
                    (aliases Enum) . map)
                  (arguments PLACEHOLDER_5
                    (unary_operator &
                      (binary_operator PLACEHOLDER_2 / 1)))))))))

      PLACEHOLDER_1: Maths
      PLACEHOLDER_2: double
      PLACEHOLDER_3: number
      PLACEHOLDER_4: double_each
      PLACEHOLDER_5: numbers
      PLACEHOLDER_6: double_all
    REPRESENTATION
  end

  def test_renames_functions
    assert_representation <<~'SOLUTION', <<~REPRESENTATION
      defmodule Greeter do
        def greet(name), do: hello(name)
        def greet_all(names), do: Enum.map(names, fn name -> Greeter.greet(name) end)
        def greet_world, do: __MODULE__.greet("world")
        defp hello(name), do: "Hello, #{name}"
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (call
                  (dot
                    (aliases Enum) . map)
                  (arguments PLACEHOLDER_3
                    (anonymous_function
                      (stab_clause
                        (arguments
                          (variable PLACEHOLDER_4)) ->
                        (body
                          (call
                            (dot
                              (aliases (alias PLACEHOLDER_1)) . PLACEHOLDER_5)
                            (arguments PLACEHOLDER_4)))))))))
            (call def
              (arguments
                (function_head PLACEHOLDER_5
                  (arguments
                    (variable PLACEHOLDER_4))))
              (do_block
                (call PLACEHOLDER_6
                  (arguments PLACEHOLDER_4))))
            (call def
              (arguments
                (function_head PLACEHOLDER_7))
              (do_block
                (call
                  (dot __MODULE__ . PLACEHOLDER_5)
                  (arguments "world"))))
            (call defp
              (arguments
                (function_head PLACEHOLDER_6
                  (arguments
                    (variable PLACEHOLDER_4))))
              (do_block
                (string "Hello, "
                  (interpolation PLACEHOLDER_4)))))))

      PLACEHOLDER_1: Greeter
      PLACEHOLDER_2: greet_all
      PLACEHOLDER_3: names
      PLACEHOLDER_4: name
      PLACEHOLDER_5: greet
      PLACEHOLDER_6: hello
      PLACEHOLDER_7: greet_world
    REPRESENTATION
  end

  def test_renames_library_names_defined_in_the_solution
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Lists do
        def reverse(list), do: Enum.reverse(list)
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (call
                  (dot
                    (aliases Enum) . PLACEHOLDER_2)
                  (arguments PLACEHOLDER_3)))))))

      PLACEHOLDER_1: Lists
      PLACEHOLDER_2: reverse
      PLACEHOLDER_3: list
    REPRESENTATION
  end

  def test_renames_macros_and_guards
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Maths do
        defguard is_even(number) when rem(number, 2) == 0
        defguardp is_odd(number) when rem(number, 2) == 1
        defmacro double(number), do: number
        defmacrop triple(number), do: number

        def even?(number) when is_even(number), do: true
        def even?(number) when is_odd(number), do: false
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (binary_operator
                  (function_head PLACEHOLDER_2
                    (arguments
                      (variable PLACEHOLDER_3))) when
                  (call PLACEHOLDER_4
                    (arguments PLACEHOLDER_3))))
              (do_block
                (boolean false)))
            (call def
              (arguments
                (binary_operator
                  (function_head PLACEHOLDER_2
                    (arguments
                      (variable PLACEHOLDER_3))) when
                  (call PLACEHOLDER_5
                    (arguments PLACEHOLDER_3))))
              (do_block
                (boolean true)))
            (call defguard
              (arguments
                (binary_operator
                  (function_head PLACEHOLDER_5
                    (arguments
                      (variable PLACEHOLDER_3))) when
                  (binary_operator
                    (call rem
                      (arguments PLACEHOLDER_3 2)) == 0))))
            (call defguardp
              (arguments
                (binary_operator
                  (function_head PLACEHOLDER_4
                    (arguments
                      (variable PLACEHOLDER_3))) when
                  (binary_operator
                    (call rem
                      (arguments PLACEHOLDER_3 2)) == 1))))
            (call defmacro
              (arguments
                (function_head PLACEHOLDER_6
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block PLACEHOLDER_3))
            (call defmacrop
              (arguments
                (function_head PLACEHOLDER_7
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block PLACEHOLDER_3)))))

      PLACEHOLDER_1: Maths
      PLACEHOLDER_2: even?
      PLACEHOLDER_3: number
      PLACEHOLDER_4: is_odd
      PLACEHOLDER_5: is_even
      PLACEHOLDER_6: double
      PLACEHOLDER_7: triple
    REPRESENTATION
  end

  def test_renames_modules
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop.Counter do
        def count, do: 1
        def twice, do: Shop.Counter.count() * 2
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1) (alias PLACEHOLDER_2)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_3))
              (do_block
                (binary_operator
                  (call
                    (dot
                      (aliases (alias PLACEHOLDER_1) (alias PLACEHOLDER_2)) . PLACEHOLDER_4)) * 2)))
            (call def
              (arguments
                (function_head PLACEHOLDER_4))
              (do_block 1)))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: Counter
      PLACEHOLDER_3: twice
      PLACEHOLDER_4: count
    REPRESENTATION
  end

  def test_renames_nested_modules
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        defmodule Counter do
          def count, do: 1
        end

        def total, do: Shop.Counter.count()
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2))
              (do_block
                (call
                  (dot
                    (aliases (alias PLACEHOLDER_1) (alias PLACEHOLDER_3)) . PLACEHOLDER_4))))
            (call defmodule
              (arguments
                (module_name (alias PLACEHOLDER_3)))
              (module_body
                (call def
                  (arguments
                    (function_head PLACEHOLDER_4))
                  (do_block 1)))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: total
      PLACEHOLDER_3: Counter
      PLACEHOLDER_4: count
    REPRESENTATION
  end

  def test_renames_protocols
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defprotocol Shape do
        def area(shape)
      end
    SOLUTION
      (source
        (call defprotocol
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))))))

      PLACEHOLDER_1: Shape
      PLACEHOLDER_2: area
      PLACEHOLDER_3: shape
    REPRESENTATION
  end

  def test_renames_structs
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Car do
        defstruct [:wheels, :color]

        def new(color), do: %__MODULE__{wheels: 4, color: color}
        def repaint(car), do: %Car{car | color: "red"}
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (map
                  (struct
                    (aliases (alias PLACEHOLDER_1)))
                  (map_content
                    (binary_operator PLACEHOLDER_3 |
                      (map_update
                        (tuple :color "red")))))))
            (call def
              (arguments
                (function_head PLACEHOLDER_4
                  (arguments
                    (variable PLACEHOLDER_5))))
              (do_block
                (map
                  (struct __MODULE__)
                  (map_content
                    (tuple :color PLACEHOLDER_5)
                    (tuple :wheels 4)))))
            (call defstruct
              (arguments
                (list :wheels :color))))))

      PLACEHOLDER_1: Car
      PLACEHOLDER_2: repaint
      PLACEHOLDER_3: car
      PLACEHOLDER_4: new
      PLACEHOLDER_5: color
    REPRESENTATION
  end

  def test_renames_types
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        @type price :: integer
        @typep name :: String.t()
        @opaque item :: {name, price}

        @spec total([item, ...]) :: price
        def total(items), do: length(items)
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (variable PLACEHOLDER_3))))
              (do_block
                (call length
                  (arguments PLACEHOLDER_3)))
              (unary_operator @
                (call spec
                  (arguments
                    (binary_operator
                      (call PLACEHOLDER_2
                        (arguments
                          (list PLACEHOLDER_4
                            (identifier ...)))) :: PLACEHOLDER_5)))))
            (unary_operator @
              (call opaque
                (arguments
                  (type_definition PLACEHOLDER_4 ::
                    (tuple PLACEHOLDER_6 PLACEHOLDER_5)))))
            (unary_operator @
              (call type
                (arguments
                  (type_definition PLACEHOLDER_5 :: integer))))
            (unary_operator @
              (call typep
                (arguments
                  (type_definition PLACEHOLDER_6 ::
                    (call
                      (dot
                        (aliases String) . t)))))))))

      PLACEHOLDER_1: Shop
      PLACEHOLDER_2: total
      PLACEHOLDER_3: items
      PLACEHOLDER_4: item
      PLACEHOLDER_5: price
      PLACEHOLDER_6: name
    REPRESENTATION
  end

  def test_renames_variables_in_matches_and_functions
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      def first_total(orders) do
        {:ok, order} = Enum.fetch(orders, 0)
        Enum.map(order, fn {_, price} -> price end)
      end
    SOLUTION
      (source
        (call def
          (arguments
            (function_head PLACEHOLDER_1
              (arguments
                (variable PLACEHOLDER_2))))
          (do_block
            (binary_operator
              (tuple :ok
                (variable PLACEHOLDER_3)) =
              (call
                (dot
                  (aliases Enum) . fetch)
                (arguments PLACEHOLDER_2 0)))
            (call
              (dot
                (aliases Enum) . map)
              (arguments PLACEHOLDER_3
                (anonymous_function
                  (stab_clause
                    (arguments
                      (tuple _
                        (variable PLACEHOLDER_4))) ->
                    (body PLACEHOLDER_4))))))))

      PLACEHOLDER_1: first_total
      PLACEHOLDER_2: orders
      PLACEHOLDER_3: order
      PLACEHOLDER_4: price
    REPRESENTATION
  end

  def test_renames_variables
    assert_representation <<~SOLUTION, <<~REPRESENTATION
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
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (call def
              (arguments
                (function_head PLACEHOLDER_2
                  (arguments
                    (list
                      (binary_operator
                        (variable PLACEHOLDER_3) |
                        (variable PLACEHOLDER_4)))
                    (tuple
                      (variable PLACEHOLDER_5)
                      (variable PLACEHOLDER_6))
                    (variable PLACEHOLDER_7))))
              (do_block
                (binary_operator
                  (variable PLACEHOLDER_8) =
                  (binary_operator
                    (call
                      (dot PLACEHOLDER_7 .)
                      (arguments PLACEHOLDER_3)) + PLACEHOLDER_6))
                (call case
                  (arguments PLACEHOLDER_4)
                  (do_block
                    (stab_clause
                      (arguments
                        (list)) ->
                      (body PLACEHOLDER_8))
                    (stab_clause
                      (arguments
                        (variable PLACEHOLDER_9)) ->
                      (body
                        (call for
                          (arguments
                            (binary_operator
                              (variable PLACEHOLDER_10) <- PLACEHOLDER_9))
                          (do_block
                            (binary_operator PLACEHOLDER_10 + PLACEHOLDER_8))))))))))))

      PLACEHOLDER_1: Maths
      PLACEHOLDER_2: total
      PLACEHOLDER_3: first
      PLACEHOLDER_4: rest
      PLACEHOLDER_5: _ignored
      PLACEHOLDER_6: start
      PLACEHOLDER_7: fun
      PLACEHOLDER_8: sum
      PLACEHOLDER_9: others
      PLACEHOLDER_10: number
    REPRESENTATION
  end
end
