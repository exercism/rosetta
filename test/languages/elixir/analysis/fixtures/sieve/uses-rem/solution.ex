defmodule Sieve do
  def prime?(number, divisor), do: rem(number, divisor) != 0
end
