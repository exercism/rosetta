defmodule FileSniffer do
  def type_from_binary(<<0x7F, 0x45, 0x4C, 0x46>>), do: "application/octet-stream"
end
