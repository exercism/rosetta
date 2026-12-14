defmodule TopSecret do
  def decode_secret_message(string) do
    {_, parts} = Macro.prewalk(to_ast(string), [], &decode_secret_message_part/2)
    parts |> Enum.reverse() |> Enum.join()
  end
end
