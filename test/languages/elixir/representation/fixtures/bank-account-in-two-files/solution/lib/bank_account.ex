defmodule BankAccount do
  @moduledoc "A bank account that several processes can use at once."
  use Agent

  alias BankAccount.Account

  def open, do: Agent.start_link(fn -> %Account{} end) |> elem(1)

  def close(pid), do: Agent.update(pid, &%{&1 | open: false})

  def balance(pid) do
    case Agent.get(pid, & &1) do
      %Account{open: false} -> {:error, :account_closed}
      %Account{balance: balance} -> balance
    end
  end

  def deposit(pid, amount) do
    Agent.get_and_update(pid, fn account ->
      case Account.deposit(account, amount) do
        {:ok, updated} -> {:ok, updated}
        error -> {error, account}
      end
    end)
  end
end
