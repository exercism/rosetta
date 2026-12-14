defmodule CaptainsLog do
  def random_stardate, do: :random.uniform() * 1000 + 41_000
end
