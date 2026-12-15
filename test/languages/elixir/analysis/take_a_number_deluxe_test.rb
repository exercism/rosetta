require "test_helper"

class ElixirTakeANumberDeluxeAnalysisTest < RosettaTest
  track "elixir"
  exercise "take-a-number-deluxe"

  def test_callback_without_impl
    assert_comments ["elixir.take-a-number-deluxe.annotate_impl_genserver (actionable)"], <<~SOLUTION
      defmodule TakeANumberDeluxe do
        use GenServer

        def init(state), do: {:ok, state}
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule TakeANumberDeluxe do
        use GenServer

        @impl GenServer
        def init(state), do: {:ok, state}

        @impl true
        def handle_call(:report_state, _, state), do: {:reply, state, state}
        def handle_call(_, _, state), do: {:reply, :error, state}
      end
    SOLUTION
  end

  def test_no_genserver
    assert_comments ["elixir.take-a-number-deluxe.use_genserver (actionable)"], <<~SOLUTION
      defmodule TakeANumberDeluxe do
        @impl GenServer
        def init(state), do: {:ok, state}
      end
    SOLUTION
  end
end
