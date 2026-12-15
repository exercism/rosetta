defmodule TakeANumber do
  alias __MODULE__, as: Machine

  def start() do
    spawn(fn -> Machine.loop(0) end)
  end

  def loop(state) do
    receive do
      {:report_state, sender_pid} ->
        send(sender_pid, state)
        loop(state)

      {:take_a_number, sender_pid} ->
        send(sender_pid, state + 1)
