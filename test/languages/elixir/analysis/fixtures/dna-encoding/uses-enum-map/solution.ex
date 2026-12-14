defmodule DNA do
  def encode(dna), do: Enum.map(dna, &encode_nucleotide/1)
end
