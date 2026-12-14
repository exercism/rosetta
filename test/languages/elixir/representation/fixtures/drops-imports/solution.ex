defmodule Maths do
  import Bitwise
  import :math, only: [pi: 0]
  alias Maths.{Fraction, Complex}
  alias Maths.Matrix, as: M
  require Logger

  def double(number) do
    import Integer
    number * 2
  end
end
