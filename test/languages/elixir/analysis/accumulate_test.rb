require "test_helper"

class ElixirAccumulateAnalysisTest < RosettaTest
  track "elixir"
  exercise "accumulate"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Accumulate do
        def accumulate([], _), do: []
        def accumulate([head | tail], fun), do: [fun.(head) | accumulate(tail, fun)]
      end
    SOLUTION
  end

  def test_uses_enum_map
    assert_comments ["elixir.accumulate.use_recursion (essential)"], <<~SOLUTION
      defmodule Accumulate do
        def accumulate(list, fun), do: Enum.map(list, fun)
      end
    SOLUTION
  end
end
