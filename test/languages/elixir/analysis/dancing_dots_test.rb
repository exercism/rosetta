require "test_helper"

class ElixirDancingDotsAnalysisTest < RosettaTest
  track "elixir"
  exercise "dancing-dots"

  def test_callback_without_impl
    assert_comments ["elixir.dancing-dots.annotate_impl_animation (actionable)"], <<~SOLUTION
      defmodule DancingDots.Flicker do
        use DancingDots.Animation

        def handle_frame(dot, _, _), do: dot
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule DancingDots.Animation do
        @callback init(opts) :: {:ok, opts}

        defmacro __using__(_) do
          quote do
            @behaviour DancingDots.Animation
            def init(opts), do: {:ok, opts}
            defoverridable init: 1
          end
        end
      end

      defmodule DancingDots.Flicker do
        use DancingDots.Animation

        @impl DancingDots.Animation
        def handle_frame(dot, _, _), do: dot
      end
    SOLUTION
  end

  def test_reimplements_init_in_flicker
    assert_comments ["elixir.dancing-dots.do_not_reimplement_init (essential)"], <<~SOLUTION
      defmodule DancingDots.Flicker do
        use DancingDots.Animation

        @impl DancingDots.Animation
        def init(opts), do: {:ok, opts}

        @impl DancingDots.Animation
        def handle_frame(dot, _, _), do: dot
      end
    SOLUTION
  end
end
