defmodule TwoFer do
  @moduledoc "Shares things"

  @spec two_fer(String.t()) :: String.t()
  def two_fer(name \\ "you")
  def two_fer(name) when is_binary(name), do: "One for #{name}, one for me."
end
