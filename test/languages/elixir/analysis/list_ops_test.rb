require "test_helper"

class ElixirListOpsAnalysisTest < RosettaTest
  track "elixir"
  exercise "list-ops"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule ListOps do
        def count([]), do: 0
        def count([_ | tail]), do: 1 + count(tail)
      end
    SOLUTION
  end

  def test_uses_concatenation_operator
    assert_comments ["elixir.list-ops.do_not_use_list_functions (essential)"], <<~SOLUTION
      defmodule ListOps do
        def append(a, b), do: a ++ b
      end
    SOLUTION
  end

  def test_uses_length
    assert_comments ["elixir.list-ops.do_not_use_list_functions (essential)"], <<~SOLUTION
      defmodule ListOps do
        def count(list), do: length(list)
      end
    SOLUTION
  end
end
