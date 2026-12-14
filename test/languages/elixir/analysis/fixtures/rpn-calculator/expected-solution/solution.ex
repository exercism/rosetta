defmodule RPNCalculator do
  def calculate_verbose(stack, operation) do
    {:ok, operation.(stack)}
  rescue
    e -> {:error, e.message}
  end
end
