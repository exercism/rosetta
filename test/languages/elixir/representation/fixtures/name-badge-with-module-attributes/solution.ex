defmodule NameBadge do
  @owner_department "OWNER"
  @separator " - "

  @spec print(integer() | nil, String.t(), String.t() | nil) :: String.t()
  def print(id, name, department) do
    department = if department, do: String.upcase(department), else: @owner_department

    [id_label(id), name, department]
    |> Enum.reject(&is_nil/1)
    |> Enum.join(@separator)
  end

  defp id_label(nil), do: nil
  defp id_label(id), do: "[#{id}]"
end
