defmodule TakeANumber do
  use GenServer

  def start, do: GenServer.start(__MODULE__, 0)
end
