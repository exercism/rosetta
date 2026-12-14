defmodule Newsletter do
  def open_log(path), do: File.open!(path, [:write, :utf8])
end
