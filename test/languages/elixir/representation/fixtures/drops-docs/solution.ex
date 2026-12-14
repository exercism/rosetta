defmodule Maths do
  @moduledoc """
  Simple maths
  """

  @typedoc "The sum of two numbers"
  @type total :: integer

  @doc "Adds two numbers"
  def add(left, right), do: left + right

  @doc false
  def double(number), do: number * 2
end
