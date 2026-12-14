defmodule NeedForSpeed do
  import IO, only: [puts: 1]
  import IO.ANSI, except: [color: 1]

  def print(text), do: puts(text)
end
