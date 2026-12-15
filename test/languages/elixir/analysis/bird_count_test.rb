require "test_helper"

class ElixirBirdCountAnalysisTest < RosettaTest
  track "elixir"
  exercise "bird-count"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule BirdCount do
        def total([]), do: 0
        def total([head | tail]), do: head + total(tail)
      end
    SOLUTION
  end

  def test_uses_comprehension
    assert_comments ["elixir.bird-count.use_recursion (essential)"], <<~SOLUTION
      defmodule BirdCount do
        def busy_days(list), do: length(for count <- list, count >= 5, do: count)
      end
    SOLUTION
  end

  def test_uses_enum_sum
    assert_comments ["elixir.bird-count.use_recursion (essential)"], <<~SOLUTION
      defmodule BirdCount do
        def total(list), do: Enum.sum(list)
      end
    SOLUTION
  end
end
