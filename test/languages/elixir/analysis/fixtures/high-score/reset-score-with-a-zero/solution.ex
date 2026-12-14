defmodule HighScore do
  @initial_score 0

  def reset_score(scores, name), do: Map.put(scores, name, 0)
end
