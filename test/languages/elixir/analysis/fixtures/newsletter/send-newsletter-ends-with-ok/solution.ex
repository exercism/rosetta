defmodule Newsletter do
  def send_newsletter(emails_path, log_path, send_fun) do
    log = open_log(log_path)
    for email <- read_emails(emails_path), send_fun.(email) == :ok, do: log_sent_email(log, email)
    close_log(log)
    :ok
  end
end
