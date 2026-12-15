require "test_helper"

class ElixirLanguageListAnalysisTest < RosettaTest
  track "elixir"
  exercise "language-list"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule LanguageList do
        def count(list), do: length(list)
      end
    SOLUTION
  end

  def test_uses_enum_count
    assert_comments ["elixir.language-list.do_not_use_enum (essential)"], <<~SOLUTION
      defmodule LanguageList do
        def count(list), do: Enum.count(list)
      end
    SOLUTION
  end
end
