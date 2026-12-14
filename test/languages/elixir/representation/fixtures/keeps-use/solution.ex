defmodule Counter do
  use GenServer
  def init(count), do: {:ok, count}
end
