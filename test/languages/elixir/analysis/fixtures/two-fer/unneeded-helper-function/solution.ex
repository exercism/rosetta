defmodule TwoFer do
  @moduledoc "Shares things"

  @spec two_fer(String.t()) :: String.t()
  def two_fer(name \\ "you") when is_binary(name), do: greet(name)

  defp greet(name), do: "One for #{name}, one for me."
end
