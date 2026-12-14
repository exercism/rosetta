defmodule CaptainsLog do
  def random_stardate, do: :rand.uniform_real() * 1000 + 41_000
end
