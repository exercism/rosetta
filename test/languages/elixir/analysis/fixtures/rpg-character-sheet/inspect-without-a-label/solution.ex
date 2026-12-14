defmodule RPG.CharacterSheet do
  def run do
    welcome()

    %{name: ask_name(), class: ask_class(), level: ask_level()}
    |> IO.inspect()
  end
end
