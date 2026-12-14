defmodule Chessboard do
  def file_range, do: ?A..?H
  def files, do: Enum.map(?A..?H, &<<&1>>)
end
