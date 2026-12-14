defmodule CaptainsLog do
  def random_ship_registry_number, do: "NCC-#{:rand.uniform(9000) + 999}"
end
