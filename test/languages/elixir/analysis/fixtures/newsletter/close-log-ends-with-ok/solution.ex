defmodule Newsletter do
  def close_log(pid) do
    File.close(pid)
    :ok
  end
end
