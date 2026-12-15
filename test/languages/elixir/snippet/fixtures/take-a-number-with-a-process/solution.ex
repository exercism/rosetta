

defmodule TakeANumber do
  @moduledoc ~S"""
  A machine that hands out numbers, one at a time.
  """
  alias __MODULE__, as: Machine

  @doc "Starts the machine, which hands out 1 first."
  def start() do
    spawn(fn -> Machine.loop(0) end)
  end



  @doc false
  def loop(state) do
    receive do
      {:report_state, sender_pid} ->
        send(sender_pid, state)
        loop(state)

      {:take_a_number, sender_pid} ->
        send(sender_pid, state + 1)
        loop(state + 1)

      :stop ->
        nil

      _ ->
        loop(state)
    end
  end
end


