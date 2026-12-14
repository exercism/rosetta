defmodule Lasagna do
  def preparation_time_in_minutes(layers), do: layers * 2
  def total_time_in_minutes(layers, minutes), do: layers * 2 + minutes
end
