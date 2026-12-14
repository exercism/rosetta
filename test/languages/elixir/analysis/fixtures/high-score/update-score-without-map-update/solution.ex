defmodule HighScore do
  @initial_score 0

  def update_score(scores, name, score), do: Map.put(scores, name, scores[name] + score)
end
