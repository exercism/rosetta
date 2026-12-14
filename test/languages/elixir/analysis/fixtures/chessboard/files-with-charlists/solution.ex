defmodule Chessboard do
  def file_range, do: ?A..?H
  def files, do: Enum.map(file_range(), &to_string([&1]))
end
