defmodule RPG.CharacterSheet do
  def run do
    %{name: ask_name(), class: ask_class(), level: ask_level()}
    |> IO.inspect(label: "Your character")
  end
end
