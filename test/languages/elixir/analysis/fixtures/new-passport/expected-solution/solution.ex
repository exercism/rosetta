defmodule NewPassport do
  def get_new_passport(now, birthday, form) do
    with {:ok, timestamp} <- enter_building(now),
         {:ok, checksum} <- stamp_form(timestamp, form) do
      {:ok, {timestamp, checksum, birthday}}
    else
      {:error, message} -> {:error, message}
    end
  end
end
