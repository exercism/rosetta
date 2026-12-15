require "test_helper"

class ElixirRpnCalculatorAnalysisTest < RosettaTest
  track "elixir"
  exercise "rpn-calculator"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule RPNCalculator do
        def calculate_verbose(stack, operation) do
          {:ok, operation.(stack)}
        rescue
          e -> {:error, e.message}
        end
      end
    SOLUTION
  end
end
