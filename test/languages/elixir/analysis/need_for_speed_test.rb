require "test_helper"

class ElixirNeedForSpeedAnalysisTest < RosettaTest
  track "elixir"
  exercise "need-for-speed"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule NeedForSpeed do
        import IO, only: [puts: 1]
        import IO.ANSI, except: [color: 1]

        def print(text), do: puts(text)
      end
    SOLUTION
  end

  def test_imports_ansi_without_except
    assert_comments ["elixir.need-for-speed.import_ANSI_with_except (actionable)"], <<~SOLUTION
      defmodule NeedForSpeed do
        import IO, only: [puts: 1]
        import IO.ANSI
      end
    SOLUTION
  end

  def test_imports_io_without_only
    assert_comments ["elixir.need-for-speed.import_IO_with_only (actionable)"], <<~SOLUTION
      defmodule NeedForSpeed do
        import IO
        import IO.ANSI, except: [color: 1]
      end
    SOLUTION
  end
end
