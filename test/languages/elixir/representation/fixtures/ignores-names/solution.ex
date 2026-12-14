defmodule Maths do
  @limit 10
  def add(left, right), do: min(left + right, @limit)
end
