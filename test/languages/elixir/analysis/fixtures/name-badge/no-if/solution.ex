defmodule NameBadge do
  def print(nil, name), do: name
  def print(id, name), do: "[#{id}] - #{name}"
end
