require "test_helper"

class ElixirRepresentationRulesTest < RosettaTest
  track "elixir"

  def test_adds_empty_brackets_after_a_pipe
    solution = <<~SOLUTION
      def shout(name, ending), do: name |> String.trim |> ending
    SOLUTION
    assert_same_representation solution, <<~SAME
      def shout(name, ending), do: name |> String.trim() |> ending()
    SAME
    refute_same_representation solution, <<~DIFFERENT
      def shout(name, ending), do: name |> String.trim |> ending(1)
    DIFFERENT
  end

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      defmodule Maths do
        def add(left, right
      end
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      def add(left, right), do: left + right # The sum
    SOLUTION
      def add(left, right), do: left + right
    SAME
  end

  def test_drops_docs
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Maths do
        @moduledoc """
        Simple maths
        """

        @typedoc "The sum of two numbers"
        @type total :: integer

        @doc "Adds two numbers"
        def add(left, right), do: left + right

        @doc false
        def double(number), do: number * 2
      end
    SOLUTION
      defmodule Maths do
        @type total :: integer
        def add(left, right), do: left + right
        def double(number), do: number * 2
      end
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Maths do
        import Bitwise
        import :math, only: [pi: 0]
        alias Maths.{Fraction, Complex}
        alias Maths.Matrix, as: M
        require Logger

        def double(number) do
          import Integer
          number * 2
        end
      end
    SOLUTION
      defmodule Maths do
        def double(number), do: number * 2
      end
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0b11
    SOLUTION
      limit = 3
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      def greet(name) do
        IO.puts(name)
        Greeter.wave()
      end
    SOLUTION
      def greet(name) do
        IO.puts name
        Greeter.wave
      end
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width, height), do: (width * height) + 1
    SOLUTION
      def area(width, height), do: width * height + 1
    SAME
  end

  def test_ignores_character_codes
    assert_same_representation <<~SOLUTION, <<~SAME
      letter = ?a
    SOLUTION
      letter = 97
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1_000
    SOLUTION
      limit = 1000
    SAME
  end

  def test_ignores_empty_brackets_after_a_field
    assert_same_representation <<~SOLUTION, <<~SAME
      def wheels(car), do: car.wheels()
    SOLUTION
      def wheels(car), do: car.wheels
    SAME
  end

  def test_ignores_empty_brackets_in_types
    assert_same_representation <<~SOLUTION, <<~SAME
      @type total() :: integer()
      @spec greet(String.t()) :: total()
      def greet(name), do: String.length(name)
    SOLUTION
      @type total :: integer
      @spec greet(String.t) :: total
      def greet(name), do: String.length(name)
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "one\stwo"
    SOLUTION
      text = "one two"
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 1.0e3
    SOLUTION
      rate = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0x1F
    SOLUTION
      limit = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 0o17
    SOLUTION
      limit = 15
    SAME
  end

  def test_ignores_quote_style_around_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      def greet(name) do
        """
        Hello #{name}
        """
      end
    SOLUTION
      def greet(name), do: "Hello #{name}\n"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~'SAME'
      text = """
      one
        two
      """
      empty = """
      """
      key = :"name"
    SOLUTION
      text = "one\n  two\n"
      empty = ""
      key = :name
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      def add(left, right) do
        sum = left + right; sum
      end
    SOLUTION
      def add(left, right) do
        sum = left + right
        sum
      end
    SAME
  end

  def test_ignores_space_character_codes
    assert_same_representation <<~'SOLUTION', <<~SAME
      space = ?\s
    SOLUTION
      space = 32
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      numbers = [
        1,
        2,
      ]
    SOLUTION
      numbers = [1, 2]
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 1.50
    SOLUTION
      rate = 1.5
    SAME
  end

  def test_keeps_a_spec_that_has_no_function_after_it
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Maths do
        def one, do: 1
        @spec two() :: integer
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
              (do_block 1))
            (unary_operator @
              (call spec
                (arguments
                  (binary_operator two :: integer)))))))

      PLACEHOLDER_1: Maths
      PLACEHOLDER_2: one
    REPRESENTATION
  end

  def test_keeps_atoms_with_spaces
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      key = :"first name"
    SOLUTION
      key = :first
    DIFFERENT
  end

  def test_keeps_both_styles_of_map_update_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def repaint(car), do: %{car | color: 1}
    SOLUTION
      def repaint(car), do: %{car | :color => 1}
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def area(width, height), do: width * (height + 1)
    SOLUTION
      def area(width, height), do: width * height + 1
    DIFFERENT
  end

  def test_keeps_calls_apart_from_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def start(fun), do: fun.()
    SOLUTION
      def start(fun), do: fun
    DIFFERENT
  end

  def test_keeps_characters_apart_from_their_hex_codes
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      letter = "A"
    SOLUTION
      letter = "\x41"
    DIFFERENT
  end

  def test_keeps_characters_apart_from_their_unicode_codes
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      letter = "A"
    SOLUTION
      letter = "\u0041"
    DIFFERENT
  end

  def test_keeps_charlists_apart_from_lists_of_codes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letters = 'ab'
    SOLUTION
      letters = [97, 98]
    DIFFERENT
  end

  def test_keeps_charlists_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "one"
    SOLUTION
      text = 'one'
    DIFFERENT
  end

  def test_keeps_empty_brackets_outside_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = integer()
    SOLUTION
      total = integer
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      number = 1
    SOLUTION
      number = 1.0
    DIFFERENT
  end

  def test_keeps_if_apart_from_else
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def size(number), do: if(number > 9, do: :big, else: :small)
    SOLUTION
      def size(number), do: if(number > 9, do: :small, else: :big)
    DIFFERENT
  end

  def test_keeps_options_before_a_do_block
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def index(words), do: for(word <- words, into: %{}, do: {word, 1})
    SOLUTION
      def index(words), do: for(word <- words, do: {word, 1})
    DIFFERENT
  end

  def test_keeps_quoted_keys_with_spaces_apart_from_pairs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      options = ["line width": 1]
    SOLUTION
      options = [{:"line width", 1}]
    DIFFERENT
  end

  def test_keeps_string_keys_apart_from_atom_keys
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      size = %{width: 1}
    SOLUTION
      size = %{"width" => 1}
    DIFFERENT
  end

  def test_keeps_try_keywords_apart_from_a_try_block
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      try(do: run(), rescue: (error -> error))
    SOLUTION
      try do
        run()
      rescue
        error -> error
      end
    DIFFERENT
  end

  def test_keeps_types_with_parameters
    assert_representation <<~SOLUTION, <<~REPRESENTATION
      defmodule Shop do
        @type pair(item) :: {item, item}
      end
    SOLUTION
      (source
        (call defmodule
          (arguments
            (module_name (alias PLACEHOLDER_1)))
          (module_body
            (unary_operator @
              (call type
                (arguments
                  (type_definition
                    (call pair
                      (arguments item)) ::
                    (tuple item item))))))))

      PLACEHOLDER_1: Shop
    REPRESENTATION
  end

  def test_keeps_use
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defmodule Counter do
        use GenServer
        def init(count), do: {:ok, count}
      end
    SOLUTION
      defmodule Counter do
        def init(count), do: {:ok, count}
      end
    DIFFERENT
  end

  def test_treats_a_module_with_a_do_keyword_as_a_block
    assert_same_representation <<~SOLUTION, <<~SAME
      defmodule Maths, do: def(one, do: 1)
    SOLUTION
      defmodule Maths do
        def one, do: 1
      end
    SAME
  end

  def test_treats_an_empty_charlist_as_an_empty_list
    assert_same_representation <<~SOLUTION, <<~SAME
      letters = ''
    SOLUTION
      letters = []
    SAME
  end

  def test_treats_bracketed_statements_as_a_block
    assert_same_representation <<~SOLUTION, <<~SAME
      def greet(name), do: (IO.puts("Hello"); IO.puts(name))
    SOLUTION
      def greet(name) do
        IO.puts("Hello")
        IO.puts(name)
      end
    SAME
  end

  def test_treats_do_keyword_after_other_options_as_a_block
    assert_same_representation <<~SOLUTION, <<~SAME
      def index(words), do: for(word <- words, into: %{}, do: {word, 1})
    SOLUTION
      def index(words) do
        for word <- words, into: %{} do
          {word, 1}
        end
      end
    SAME
  end

  def test_treats_do_keywords_as_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      def size(number), do: if(number > 9, do: :big, else: :small)
    SOLUTION
      def size(number) do
        if number > 9 do
          :big
        else
          :small
        end
      end
    SAME
  end

  def test_treats_keyword_lists_as_lists_of_pairs
    assert_same_representation <<~SOLUTION, <<~SAME
      options = [width: 1, height: 2]
      size = %{width: 1}
      draw(size, color: :red)
    SOLUTION
      options = [{:width, 1}, {:height, 2}]
      size = %{:width => 1}
      draw(size, [{:color, :red}])
    SAME
  end
end
