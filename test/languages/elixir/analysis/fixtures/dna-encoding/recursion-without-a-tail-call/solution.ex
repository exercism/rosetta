defmodule DNA do
  def encode([]), do: <<>>
  def encode([n | rest]), do: <<n::4, encode(rest)::bitstring>>
end
