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

  def test_keeps_blank_line_after_doc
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
end
