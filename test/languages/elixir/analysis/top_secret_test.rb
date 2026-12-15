require "test_helper"

class ElixirTopSecretAnalysisTest < RosettaTest
  track "elixir"
  exercise "top-secret"

  def test_decodes_without_to_ast
    assert_comments ["elixir.top-secret.function_reuse (essential)"], <<~SOLUTION
      defmodule TopSecret do
        def decode_secret_message(string) do
          ast = Code.string_to_quoted!(string)
          {_, parts} = Macro.prewalk(ast, [], &decode_secret_message_part/2)
          parts |> Enum.reverse() |> Enum.join()
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule TopSecret do
        def decode_secret_message(string) do
          {_, parts} = Macro.prewalk(to_ast(string), [], &decode_secret_message_part/2)
          parts |> Enum.reverse() |> Enum.join()
        end
      end
    SOLUTION
  end
end
