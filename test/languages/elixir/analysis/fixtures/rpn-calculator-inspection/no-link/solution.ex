defmodule RPNCalculatorInspection do
  def start_reliability_check(calculator, input) do
    %{input: input, pid: spawn(fn -> calculator.(input) end)}
  end
end
