defmodule Greeter do
  defguard is_polite(level) when level > 0
  def polite?(greeting), do: greeting == "Hello"
end
