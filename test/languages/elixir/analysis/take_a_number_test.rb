require "test_helper"

class ElixirTakeANumberAnalysisTest < RosettaTest
  track "elixir"
  exercise "take-a-number"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule TakeANumber do
        def start, do: spawn(fn -> loop(0) end)

        defp loop(state) do
          receive do
            _ -> loop(state + 1)
          end
        end
      end
    SOLUTION
  end

  def test_uses_agent
    assert_comments ["elixir.take-a-number.do_not_use_abstractions (essential)"], <<~SOLUTION
      defmodule TakeANumber do
        def start, do: Agent.start(fn -> 0 end)
      end
    SOLUTION
  end

  def test_uses_genserver
    assert_comments ["elixir.take-a-number.do_not_use_abstractions (essential)"], <<~SOLUTION
      defmodule TakeANumber do
        use GenServer

        def start, do: GenServer.start(__MODULE__, 0)
      end
    SOLUTION
  end
end
