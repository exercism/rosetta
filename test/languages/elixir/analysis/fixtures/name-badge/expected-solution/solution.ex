defmodule NameBadge do
  def print(id, name), do: if(id, do: "[#{id}] - #{name}", else: name)
end
