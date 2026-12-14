defmodule LogLevel do
  def to_label(level, _), do: label(level)

  defp label(0), do: :trace
  defp label(_), do: :unknown
end
