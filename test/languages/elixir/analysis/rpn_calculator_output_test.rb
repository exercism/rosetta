require "test_helper"

class ElixirRpnCalculatorOutputAnalysisTest < RosettaTest
  track "elixir"
  exercise "rpn-calculator-output"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule RPNCalculator.Output do
        def write(resource, filename, equation) do
          {:ok, file} = resource.open(filename)

          try do
            IO.write(file, equation)
          rescue
            _ -> {:error, "Unable to write to resource"}
          else
            _ -> {:ok, equation}
          after
            resource.close(file)
          end
        end
      end
    SOLUTION
  end

  def test_try_without_after
    assert_comments ["elixir.rpn-calculator-output.try_rescue_else_after (essential)"], <<~SOLUTION
      defmodule RPNCalculator.Output do
        def write(resource, filename, equation) do
          {:ok, file} = resource.open(filename)

          try do
            IO.write(file, equation)
          rescue
            _ -> {:error, "Unable to write to resource"}
          else
            _ -> {:ok, equation}
          end
        end
      end
    SOLUTION
  end
end
