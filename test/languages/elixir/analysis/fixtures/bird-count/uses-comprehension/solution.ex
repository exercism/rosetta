defmodule BirdCount do
  def busy_days(list), do: length(for count <- list, count >= 5, do: count)
end
