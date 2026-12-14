defmodule Username do
  def sanitize(~c""), do: ~c""

  def sanitize([head | tail]) do
    cleaned =
      case head do
        ?ä -> ~c"ae"
        ?_ -> ~c"_"
        head when head >= ?a and head <= ?z -> [head]
        _ -> ~c""
      end

    cleaned ++ sanitize(tail)
  end
end
