defmodule Greeter do
  def parse(text) do
    String.to_integer(text)
  rescue
    _ -> 0
  end
end
