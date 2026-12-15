require "test_helper"

class ElixirCommunityGardenAnalysisTest < RosettaTest
  track "elixir"
  exercise "community-garden"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule CommunityGarden do
        def register(pid, name), do: Agent.get_and_update(pid, &add(&1, name))
      end
    SOLUTION
  end

  def test_register_without_get_and_update
    assert_comments ["elixir.community-garden.use_get_and_update (essential)"], <<~SOLUTION
      defmodule CommunityGarden do
        def register(pid, name) do
          Agent.update(pid, &add(&1, name))
          Agent.get(pid, &hd/1)
        end
      end
    SOLUTION
  end
end
