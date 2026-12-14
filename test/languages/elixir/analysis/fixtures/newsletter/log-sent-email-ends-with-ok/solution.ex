defmodule Newsletter do
  def log_sent_email(pid, email) do
    IO.puts(pid, email)
    :ok
  end
end
