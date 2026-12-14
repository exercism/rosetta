defmodule Shop do
  @limit 3
  def full?(items), do: length(items) == 3
end
