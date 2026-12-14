defmodule CaptainsLog do
  def format_stardate(stardate), do: :erlang.float_to_binary(stardate, decimals: 1)
end
