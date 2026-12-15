defmodule TwoFer do
  @moduledoc """
  Shares things with the person named, or with you.
  """

  @doc "Two-fer or 1-for-you"
  @spec two_fer(String.t()) :: String.t()
  def two_fer(name \\ "you") when is_binary(name) do
    # Interpolate the name into the sentence.
    "One for #{name}, one for me."
  end
end
