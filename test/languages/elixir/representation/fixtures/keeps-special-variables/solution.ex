defmodule Maths do
  def place, do: {__MODULE__, __DIR__, __ENV__}
  defmacro caller(_), do: {__CALLER__, __STACKTRACE__}
end
