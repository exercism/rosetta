defmodule Car do
  defstruct [:wheels, :color]

  def new(color), do: %__MODULE__{wheels: 4, color: color}
  def repaint(car), do: %Car{car | color: "red"}
end
