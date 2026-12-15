require "test_helper"

class ElixirRpgCharacterSheetAnalysisTest < RosettaTest
  track "elixir"
  exercise "rpg-character-sheet"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule RPG.CharacterSheet do
        def welcome, do: IO.puts("Welcome!")

        def run do
          welcome()

          %{name: ask_name(), class: ask_class(), level: ask_level()}
          |> IO.inspect(label: "Your character")
        end
      end
    SOLUTION
  end

  def test_inspect_without_a_label
    assert_comments ["elixir.rpg-character-sheet.IO_inspect_uses_label (essential)"], <<~SOLUTION
      defmodule RPG.CharacterSheet do
        def run do
          welcome()

          %{name: ask_name(), class: ask_class(), level: ask_level()}
          |> IO.inspect()
        end
      end
    SOLUTION
  end

  def test_run_without_welcome
    assert_comments ["elixir.rpg-character-sheet.run_uses_other_functions (actionable)"], <<~SOLUTION
      defmodule RPG.CharacterSheet do
        def run do
          %{name: ask_name(), class: ask_class(), level: ask_level()}
          |> IO.inspect(label: "Your character")
        end
      end
    SOLUTION
  end

  def test_welcome_ends_with_ok
    assert_comments ["elixir.rpg-character-sheet.welcome_ends_with_IO_puts (actionable)"], <<~SOLUTION
      defmodule RPG.CharacterSheet do
        def welcome do
          IO.puts("Welcome!")
          :ok
        end
      end
    SOLUTION
  end
end
