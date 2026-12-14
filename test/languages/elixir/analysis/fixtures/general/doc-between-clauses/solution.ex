defmodule Greeter do
  def greet(nil), do: "Hello"
  @doc "Greets someone"
  def greet(name), do: name
end
