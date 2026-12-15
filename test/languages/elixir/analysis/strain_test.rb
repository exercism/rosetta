require "test_helper"

class ElixirStrainAnalysisTest < RosettaTest
  track "elixir"
  exercise "strain"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Strain do
        def keep([], _), do: []

        def keep([head | tail], fun) do
          if fun.(head), do: [head | keep(tail, fun)], else: keep(tail, fun)
        end
      end
    SOLUTION
  end

  def test_uses_enum_filter
    assert_comments ["elixir.strain.use_recursion (essential)"], <<~SOLUTION
      defmodule Strain do
        def keep(list, fun), do: Enum.filter(list, fun)
      end
    SOLUTION
  end
end
