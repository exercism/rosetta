require "test_helper"

class ElixirWineCellarAnalysisTest < RosettaTest
  track "elixir"
  exercise "wine-cellar"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule WineCellar do
        def filter(cellar, color), do: Keyword.get_values(cellar, color)
      end
    SOLUTION
  end

  def test_filters_without_get_values
    assert_comments ["elixir.wine-cellar.use_keyword_get_values (essential)"], <<~SOLUTION
      defmodule WineCellar do
        def filter(cellar, color) do
          for {^color, wine} <- cellar, do: wine
        end
      end
    SOLUTION
  end
end
