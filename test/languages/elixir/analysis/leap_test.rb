require "test_helper"

class ElixirLeapAnalysisTest < RosettaTest
  track "elixir"
  exercise "leap"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Year do
        def leap_year?(year) do
          rem(year, 4) == 0 and (rem(year, 100) != 0 or rem(year, 400) == 0)
        end
      end
    SOLUTION
  end

  def test_leaves_in_todo_comment
    assert_comments ["elixir.solution.todo_comment (informative)"], <<~SOLUTION
      defmodule Year do
        # TODO: tidy this
        def leap_year?(year), do: rem(year, 4) == 0
      end
    SOLUTION
  end

  def test_uses_erlang_calendar
    assert_comments ["elixir.leap.erlang_calendar (essential)"], <<~SOLUTION
      defmodule Year do
        def leap_year?(year), do: :calendar.is_leap_year(year)
      end
    SOLUTION
  end
end
