defmodule Greeter do
  @doc "Greets someone"
  @spec greet(String.t()) :: String.t()
  def greet(nil), do: "Hello"
  def greet(name), do: name
end
