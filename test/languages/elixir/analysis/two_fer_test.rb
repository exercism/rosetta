require "test_helper"

class ElixirTwoFerAnalysisTest < RosettaTest
  track "elixir"
  exercise "two-fer"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you") when is_binary(name), do: "One for #{name}, one for me."
      end
    SOLUTION
  end

  def test_no_default_argument
    assert_comments ["elixir.two-fer.use_default_param (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name) when is_binary(name), do: "One for #{name}, one for me."
        def two_fer, do: "One for you, one for me."
      end
    SOLUTION
  end

  def test_no_guard
    assert_comments ["elixir.two-fer.use_guards (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you"), do: "One for #{name}, one for me."
      end
    SOLUTION
  end

  def test_no_interpolation
    assert_comments ["elixir.two-fer.use_string_interpolation (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you") when is_binary(name), do: "One for " <> name <> ", one for me."
      end
    SOLUTION
  end

  def test_no_moduledoc
    assert_comments ["elixir.solution.use_module_doc (informative)"], <<~'SOLUTION'
      defmodule TwoFer do
        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you") when is_binary(name), do: "One for #{name}, one for me."
      end
    SOLUTION
  end

  def test_no_spec
    assert_comments ["elixir.solution.use_specification (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        def two_fer(name \\ "you") when is_binary(name), do: "One for #{name}, one for me."
      end
    SOLUTION
  end

  def test_unneeded_function_header
    assert_comments ["elixir.two-fer.use_of_function_header (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you")
        def two_fer(name) when is_binary(name), do: "One for #{name}, one for me."
      end
    SOLUTION
  end

  def test_unneeded_helper_function
    assert_comments ["elixir.two-fer.use_of_aux_functions (actionable)"], <<~'SOLUTION'
      defmodule TwoFer do
        @moduledoc "Shares things"

        @spec two_fer(String.t()) :: String.t()
        def two_fer(name \\ "you") when is_binary(name), do: greet(name)

        defp greet(name), do: "One for #{name}, one for me."
      end
    SOLUTION
  end
end
