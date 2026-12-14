defmodule Maths do
  def total([first | rest], {_ignored, start}, fun) do
    sum = fun.(first) + start

    case rest do
      [] -> sum
      others -> for number <- others, do: number + sum
    end
  end
end
