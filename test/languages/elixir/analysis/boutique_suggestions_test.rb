require "test_helper"

class ElixirBoutiqueSuggestionsAnalysisTest < RosettaTest
  track "elixir"
  exercise "boutique-suggestions"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule BoutiqueSuggestions do
        def get_combinations(tops, bottoms) do
          for top <- tops, bottom <- bottoms, do: {top, bottom}
        end
      end
    SOLUTION
  end

  def test_no_comprehension
    assert_comments ["elixir.boutique-suggestions.use_list_comprehensions (essential)"], <<~SOLUTION
      defmodule BoutiqueSuggestions do
        def get_combinations(tops, bottoms), do: tops |> zip(bottoms)
      end
    SOLUTION
  end

  def test_uses_enum_beside_comprehension
    assert_comments ["elixir.boutique-suggestions.use_list_comprehensions (essential)"], <<~SOLUTION
      defmodule BoutiqueSuggestions do
        def get_combinations(tops, bottoms) do
          Enum.zip(for(top <- tops, do: top), bottoms)
        end
      end
    SOLUTION
  end
end
