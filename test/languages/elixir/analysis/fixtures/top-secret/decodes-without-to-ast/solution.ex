defmodule TopSecret do
  def decode_secret_message(string) do
    ast = Code.string_to_quoted!(string)
    {_, parts} = Macro.prewalk(ast, [], &decode_secret_message_part/2)
    parts |> Enum.reverse() |> Enum.join()
  end
end
