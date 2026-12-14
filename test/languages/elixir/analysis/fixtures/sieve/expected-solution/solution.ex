defmodule Sieve do
  def primes_to(limit), do: cross_out(Enum.to_list(2..limit), [])
end
