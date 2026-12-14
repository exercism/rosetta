defmodule BasketballWebsite do
  def extract_from_path(data, path) do
    path |> String.split(".") |> Enum.reduce(data, &Map.get(&2, &1))
  end
end
