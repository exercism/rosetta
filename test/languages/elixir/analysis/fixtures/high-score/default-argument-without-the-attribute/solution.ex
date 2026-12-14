defmodule HighScore do
  @initial_score 0

  def add_player(scores, name, score \\ 0), do: Map.put(scores, name, score)
end
