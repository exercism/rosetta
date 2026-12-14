defmodule Maths do
  def double(number), do: number * 2
  def double_all(numbers), do: Enum.map(numbers, &double/1)
  def double_each(numbers), do: Enum.map(numbers, &Maths.double/1)
end
