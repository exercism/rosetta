defmodule BankAccount.Account do
  @moduledoc "One customer's account."
  defstruct balance: 0, open: true

  @type t :: %__MODULE__{balance: integer(), open: boolean()}

  def deposit(%__MODULE__{open: true} = account, amount) when amount > 0 do
    {:ok, %{account | balance: account.balance + amount}}
  end

  def deposit(%__MODULE__{open: false}, _amount), do: {:error, :account_closed}
  def deposit(_account, _amount), do: {:error, :amount_must_be_positive}
end
