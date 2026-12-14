defmodule RPNCalculatorInspection do
  def start_reliability_check(calculator, input) do
    pid = spawn(fn -> calculator.(input) end)
    Process.link(pid)
    %{input: input, pid: pid}
  end
end
