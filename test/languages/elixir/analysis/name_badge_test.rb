require "test_helper"

class ElixirNameBadgeAnalysisTest < RosettaTest
  track "elixir"
  exercise "name-badge"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule NameBadge do
        def print(id, name), do: if(id, do: "[#{id}] - #{name}", else: name)
      end
    SOLUTION
  end

  def test_no_if
    assert_comments ["elixir.name-badge.use_if (essential)"], <<~'SOLUTION'
      defmodule NameBadge do
        def print(nil, name), do: name
        def print(id, name), do: "[#{id}] - #{name}"
      end
    SOLUTION
  end
end
