defmodule NewPassport do
  def get_new_passport(now, _, form) do
    with {:ok, timestamp} <- enter_building(now) do
      stamp_form(timestamp, form)
    end
  end
end
