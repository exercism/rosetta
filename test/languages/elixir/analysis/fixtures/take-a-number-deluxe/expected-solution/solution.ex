defmodule TakeANumberDeluxe do
  use GenServer

  @impl GenServer
  def init(state), do: {:ok, state}

  @impl true
  def handle_call(:report_state, _, state), do: {:reply, state, state}
  def handle_call(_, _, state), do: {:reply, :error, state}
end
