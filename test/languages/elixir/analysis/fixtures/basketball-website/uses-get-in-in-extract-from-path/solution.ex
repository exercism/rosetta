defmodule BasketballWebsite do
  def extract_from_path(data, path), do: get_in(data, String.split(path, "."))
end
