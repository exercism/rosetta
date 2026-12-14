defmodule TakeANumber do
  def start, do: Agent.start(fn -> 0 end)
end
