defmodule TwoFer do
  @moduledoc "Shares things"

  def two_fer(name \\ "you") when is_binary(name), do: "One for #{name}, one for me."
end
