require "test_helper"

class ElixirNewsletterAnalysisTest < RosettaTest
  track "elixir"
  exercise "newsletter"

  def test_allows_open_log_with_more_options
    assert_comments [], <<~SOLUTION
      defmodule Newsletter do
        def open_log(path), do: File.open!(path, [:write, :utf8])
      end
    SOLUTION
  end

  def test_close_log_ends_with_ok
    assert_comments ["elixir.newsletter.close_log_returns_implicitly (actionable)"], <<~SOLUTION
      defmodule Newsletter do
        def close_log(pid) do
          File.close(pid)
          :ok
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Newsletter do
        def read_emails(path), do: path |> File.read!() |> String.split()
        def open_log(path), do: File.open!(path, [:write])
        def log_sent_email(pid, email), do: IO.puts(pid, email)
        def close_log(pid), do: File.close(pid)

        def send_newsletter(emails_path, log_path, send_fun) do
          log = open_log(log_path)
          for email <- read_emails(emails_path), send_fun.(email) == :ok, do: log_sent_email(log, email)
          close_log(log)
        end
      end
    SOLUTION
  end

  def test_log_sent_email_ends_with_ok
    assert_comments ["elixir.newsletter.log_sent_email_returns_implicitly (actionable)"], <<~SOLUTION
      defmodule Newsletter do
        def log_sent_email(pid, email) do
          IO.puts(pid, email)
          :ok
        end
      end
    SOLUTION
  end

  def test_log_sent_email_with_io_write
    assert_comments ["elixir.newsletter.log_sent_email_prefer_io_puts (actionable)"], <<~'SOLUTION'
      defmodule Newsletter do
        def log_sent_email(pid, email), do: IO.write(pid, email <> "\n")
      end
    SOLUTION
  end

  def test_open_log_with_append
    assert_comments ["elixir.newsletter.open_log_uses_option_write (essential)"], <<~SOLUTION
      defmodule Newsletter do
        def open_log(path), do: File.open!(path, [:append])
      end
    SOLUTION
  end

  def test_send_newsletter_ends_with_ok
    assert_comments ["elixir.newsletter.send_newsletter_returns_implicitly (actionable)"], <<~SOLUTION
      defmodule Newsletter do
        def send_newsletter(emails_path, log_path, send_fun) do
          log = open_log(log_path)
          for email <- read_emails(emails_path), send_fun.(email) == :ok, do: log_sent_email(log, email)
          close_log(log)
          :ok
        end
      end
    SOLUTION
  end

  def test_send_newsletter_without_close_log
    assert_comments ["elixir.newsletter.send_newsletter_reuses_functions (actionable)"], <<~SOLUTION
      defmodule Newsletter do
        def send_newsletter(emails_path, log_path, send_fun) do
          log = open_log(log_path)
          for email <- read_emails(emails_path), send_fun.(email) == :ok, do: log_sent_email(log, email)
          File.close(log)
        end
      end
    SOLUTION
  end
end
