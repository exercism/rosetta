require "test_helper"

class ElixirRpnCalculatorInspectionAnalysisTest < RosettaTest
  track "elixir"
  exercise "rpn-calculator-inspection"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule RPNCalculatorInspection do
        def start_reliability_check(calculator, input) do
          %{input: input, pid: spawn_link(fn -> calculator.(input) end)}
        end
      end
    SOLUTION
  end

  def test_links_by_hand
    assert_comments ["elixir.rpn-calculator-inspection.use_start_link (essential)"], <<~SOLUTION
      defmodule RPNCalculatorInspection do
        def start_reliability_check(calculator, input) do
          pid = spawn(fn -> calculator.(input) end)
          Process.link(pid)
          %{input: input, pid: pid}
        end
      end
    SOLUTION
  end

  def test_no_link
    assert_comments ["elixir.rpn-calculator-inspection.use_start_link (essential)"], <<~SOLUTION
      defmodule RPNCalculatorInspection do
        def start_reliability_check(calculator, input) do
          %{input: input, pid: spawn(fn -> calculator.(input) end)}
        end
      end
    SOLUTION
  end
end
