require "test_helper"

class ElixirLogLevelAnalysisTest < RosettaTest
  track "elixir"
  exercise "log-level"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule LogLevel do
        def to_label(level, legacy?) do
          cond do
            level == 0 and not legacy? -> :trace
            true -> :unknown
          end
        end

        def alert_recipient(level, legacy?) do
          cond do
            legacy? -> :dev1
            true -> false
          end
        end
      end
    SOLUTION
  end

  def test_to_label_without_cond
    assert_comments ["elixir.log-level.use_cond (essential)"], <<~SOLUTION
      defmodule LogLevel do
        def to_label(level, _), do: label(level)

        defp label(0), do: :trace
        defp label(_), do: :unknown
      end
    SOLUTION
  end
end
