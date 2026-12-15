require "test_helper"

class ElixirPacmanRulesAnalysisTest < RosettaTest
  track "elixir"
  exercise "pacman-rules"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Rules do
        def eat_ghost?(power_pellet_active?, touching_ghost?), do: power_pellet_active? and touching_ghost?
      end
    SOLUTION
  end

  def test_uses_double_ampersand
    assert_comments ["elixir.pacman-rules.use_strictly_boolean_operators (actionable)"], <<~SOLUTION
      defmodule Rules do
        def eat_ghost?(power_pellet_active?, touching_ghost?), do: power_pellet_active? && touching_ghost?
      end
    SOLUTION
  end

  def test_uses_exclamation_mark
    assert_comments ["elixir.pacman-rules.use_strictly_boolean_operators (actionable)"], <<~SOLUTION
      defmodule Rules do
        def lose?(power_pellet_active?, _), do: !power_pellet_active?
      end
    SOLUTION
  end
end
