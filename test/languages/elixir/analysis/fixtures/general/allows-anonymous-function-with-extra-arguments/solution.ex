defmodule Greeter do
  def shout(names), do: Enum.map(names, fn name -> greet(name, "!") end)
  defp greet(name, ending), do: "Hello, #{name}#{ending}"
end
