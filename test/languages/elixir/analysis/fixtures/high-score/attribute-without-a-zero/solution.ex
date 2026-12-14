defmodule HighScore do
  @initial_score 1

  def add_player(scores, name, score \\ @initial_score), do: Map.put(scores, name, score)
end
