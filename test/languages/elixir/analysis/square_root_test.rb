require "test_helper"

class ElixirSquareRootAnalysisTest < RosettaTest
  track "elixir"
  exercise "square-root"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule SquareRoot do
        def calculate(radicand), do: search(radicand, 1)

        defp search(radicand, guess) when guess * guess >= radicand, do: guess
        defp search(radicand, guess), do: search(radicand, guess + 1)
      end
    SOLUTION
  end

  def test_uses_math_sqrt
    assert_comments ["elixir.square-root.do_not_use_built_in_sqrt (essential)"], <<~SOLUTION
      defmodule SquareRoot do
        def calculate(radicand), do: :math.sqrt(radicand)
      end
    SOLUTION
  end

  def test_uses_power_of_a_half
    assert_comments ["elixir.square-root.do_not_use_built_in_sqrt (essential)"], <<~SOLUTION
      defmodule SquareRoot do
        def calculate(radicand), do: radicand ** 0.5
      end
    SOLUTION
  end
end
