defmodule Greeter do
  def shout(names), do: Enum.map(names, fn name -> String.upcase(name) end)
end
