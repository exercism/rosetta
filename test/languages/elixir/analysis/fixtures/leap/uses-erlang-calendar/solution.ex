defmodule Year do
  def leap_year?(year), do: :calendar.is_leap_year(year)
end
