defmodule DancingDots.Flicker do
  use DancingDots.Animation

  def handle_frame(dot, _, _), do: dot
end
