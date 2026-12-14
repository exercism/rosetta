defmodule Shop do
  @type price :: integer
  @typep name :: String.t()
  @opaque item :: {name, price}

  @spec total([item, ...]) :: price
  def total(items), do: length(items)
end
