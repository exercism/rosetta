defmodule DNA do
  def encode(dna), do: do_encode(dna, <<>>)

  defp do_encode([], acc), do: acc
  defp do_encode([n | rest], acc), do: do_encode(rest, <<acc::bitstring, n::4>>)
end
