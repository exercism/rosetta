defmodule Greeter do
  def greet(name), do: hello(name)
  def greet_all(names), do: Enum.map(names, fn name -> Greeter.greet(name) end)
  def greet_world, do: __MODULE__.greet("world")
  defp hello(name), do: "Hello, #{name}"
end
