defmodule Username do
  def sanitize([head | tail]) do
    cleaned =
      case head do
        95 -> ~c"_"
        _ -> ~c""
      end

    cleaned ++ sanitize(tail)
  end
end
