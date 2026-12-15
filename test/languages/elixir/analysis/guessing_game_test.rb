require "test_helper"

class ElixirGuessingGameAnalysisTest < RosettaTest
  track "elixir"
  exercise "guessing-game"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule GuessingGame do
        def compare(secret_number, guess \\ :no_guess)
        def compare(_, :no_guess), do: "Make a guess"
        def compare(secret_number, secret_number), do: "Correct"
        def compare(secret_number, guess) when guess > secret_number, do: "Too high"
        def compare(_, _), do: "Too low"
      end
    SOLUTION
  end

  def test_no_default_argument
    assert_comments ["elixir.guessing-game.use_default_argument (essential)"], <<~SOLUTION
      defmodule GuessingGame do
        def compare(_), do: "Make a guess"
        def compare(secret_number, guess) when guess > secret_number, do: "Too high"
        def compare(_, _), do: "Too low"
      end
    SOLUTION
  end

  def test_no_guards
    assert_comments ["elixir.guessing-game.use_guards (essential)"], <<~'SOLUTION'
      defmodule GuessingGame do
        def compare(secret_number, guess \\ :no_guess)
        def compare(_, :no_guess), do: "Make a guess"
        def compare(secret_number, secret_number), do: "Correct"
        def compare(_, _), do: "Too low"
      end
    SOLUTION
  end

  def test_uses_if
    assert_comments ["elixir.guessing-game.use_multiple_clause_functions (essential)"], <<~'SOLUTION'
      defmodule GuessingGame do
        def compare(secret_number, guess \\ :no_guess) when is_integer(secret_number) do
          if guess > secret_number, do: "Too high", else: "Too low"
        end
      end
    SOLUTION
  end
end
