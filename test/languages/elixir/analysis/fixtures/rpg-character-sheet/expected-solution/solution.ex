defmodule RPG.CharacterSheet do
  def welcome, do: IO.puts("Welcome!")

  def run do
    welcome()

    %{name: ask_name(), class: ask_class(), level: ask_level()}
    |> IO.inspect(label: "Your character")
  end
end
