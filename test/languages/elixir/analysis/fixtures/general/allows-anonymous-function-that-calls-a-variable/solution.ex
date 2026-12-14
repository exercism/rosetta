defmodule Greeter do
  def apply_to_all(names, fun), do: Enum.map(names, fn name -> fun.(name) end)
end
