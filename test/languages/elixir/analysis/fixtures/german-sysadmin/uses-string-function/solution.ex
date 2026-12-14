defmodule Username do
  def sanitize(username) do
    case username do
      _ -> String.downcase(username)
    end
  end
end
