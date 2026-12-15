require "test_helper"

class ElixirHighScoreAnalysisTest < RosettaTest
  track "elixir"
  exercise "high-score"

  def test_allows_reset_score_with_the_attribute
    assert_comments [], <<~SOLUTION
      defmodule HighScore do
        @initial_score 0

        def reset_score(scores, name), do: Map.put(scores, name, @initial_score)
      end
    SOLUTION
  end

  def test_attribute_without_a_zero
    assert_comments ["elixir.high-score.use_module_attribute (essential)"], <<~'SOLUTION'
      defmodule HighScore do
        @initial_score 1

        def add_player(scores, name, score \\ @initial_score), do: Map.put(scores, name, score)
      end
    SOLUTION
  end

  def test_default_argument_without_the_attribute
    assert_comments ["elixir.high-score.use_default_argument_with_module_attribute (actionable)"], <<~'SOLUTION'
      defmodule HighScore do
        @initial_score 0

        def add_player(scores, name, score \\ 0), do: Map.put(scores, name, score)
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule HighScore do
        @initial_score 0

        def add_player(scores, name, score \\ @initial_score), do: Map.put(scores, name, score)
        def reset_score(scores, name), do: add_player(scores, name)
        def update_score(scores, name, score), do: Map.update(scores, name, score, &(&1 + score))
      end
    SOLUTION
  end

  def test_reset_score_with_a_zero
    assert_comments ["elixir.high-score.use_module_attribute (essential)"], <<~SOLUTION
      defmodule HighScore do
        @initial_score 0

        def reset_score(scores, name), do: Map.put(scores, name, 0)
      end
    SOLUTION
  end

  def test_update_score_without_map_update
    assert_comments ["elixir.high-score.use_map_update (actionable)"], <<~SOLUTION
      defmodule HighScore do
        @initial_score 0

        def update_score(scores, name, score), do: Map.put(scores, name, scores[name] + score)
      end
    SOLUTION
  end
end
