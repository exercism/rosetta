defmodule Username do
  def sanitize(username) do
    case username do
      _ -> <<username>>
    end
  end
end
