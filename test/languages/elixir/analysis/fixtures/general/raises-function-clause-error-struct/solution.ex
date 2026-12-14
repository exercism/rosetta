defmodule Greeter do
  def greet(_), do: raise(%FunctionClauseError{})
end
