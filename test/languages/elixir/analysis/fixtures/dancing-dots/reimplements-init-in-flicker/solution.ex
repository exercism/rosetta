defmodule DancingDots.Flicker do
  use DancingDots.Animation

  @impl DancingDots.Animation
  def init(opts), do: {:ok, opts}

  @impl DancingDots.Animation
  def handle_frame(dot, _, _), do: dot
end
