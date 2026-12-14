defmodule Rules do
  def lose?(power_pellet_active?, _), do: !power_pellet_active?
end
