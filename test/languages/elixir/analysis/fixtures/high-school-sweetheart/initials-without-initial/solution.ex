defmodule HighSchoolSweetheart do
  def initials(full_name) do
    full_name |> String.split() |> Enum.map_join(" ", &String.first/1)
  end

  def pair(full_name1, full_name2) do
    """
    #{initials(full_name1)} + #{initials(full_name2)}
    """
  end
end
