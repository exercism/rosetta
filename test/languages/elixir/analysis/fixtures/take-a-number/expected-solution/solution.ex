defmodule TakeANumber do
  def start, do: spawn(fn -> loop(0) end)

  defp loop(state) do
    receive do
      _ -> loop(state + 1)
    end
  end
end
