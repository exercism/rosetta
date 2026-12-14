defmodule Maths do
  defguard is_even(number) when rem(number, 2) == 0
  defguardp is_odd(number) when rem(number, 2) == 1
  defmacro double(number), do: number
  defmacrop triple(number), do: number

  def even?(number) when is_even(number), do: true
  def even?(number) when is_odd(number), do: false
end
