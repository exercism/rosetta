defmodule Newsletter do
  def log_sent_email(pid, email), do: IO.write(pid, email <> "\n")
end
