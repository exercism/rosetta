defmodule FileSniffer do
  @spec type_from_binary(binary) :: String.t()
  def type_from_binary(file), do: binary_part(file, 0, 4)
end
