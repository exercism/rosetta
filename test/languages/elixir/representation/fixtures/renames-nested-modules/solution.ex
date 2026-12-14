defmodule Shop do
  defmodule Counter do
    def count, do: 1
  end

  def total, do: Shop.Counter.count()
end
