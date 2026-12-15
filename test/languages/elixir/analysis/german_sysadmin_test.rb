require "test_helper"

class ElixirGermanSysadminAnalysisTest < RosettaTest
  track "elixir"
  exercise "german-sysadmin"

  def test_code_point_as_an_integer
    assert_comments ["elixir.solution.no_integer_literal (actionable)"], <<~SOLUTION
      defmodule Username do
        def sanitize([head | tail]) do
          cleaned =
            case head do
              95 -> ~c"_"
              _ -> ~c""
            end

          cleaned ++ sanitize(tail)
        end
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Username do
        def sanitize(~c""), do: ~c""

        def sanitize([head | tail]) do
          cleaned =
            case head do
              ?ä -> ~c"ae"
              ?_ -> ~c"_"
              head when head >= ?a and head <= ?z -> [head]
              _ -> ~c""
            end

          cleaned ++ sanitize(tail)
        end
      end
    SOLUTION
  end

  def test_no_case
    assert_comments ["elixir.german-sysadmin.use_case (essential)"], <<~SOLUTION
      defmodule Username do
        def sanitize(username), do: username
      end
    SOLUTION
  end

  def test_uses_bitstring
    assert_comments ["elixir.german-sysadmin.no_string (essential)"], <<~SOLUTION
      defmodule Username do
        def sanitize(username) do
          case username do
            _ -> <<username>>
          end
        end
      end
    SOLUTION
  end

  def test_uses_string_function
    assert_comments ["elixir.german-sysadmin.no_string (essential)"], <<~SOLUTION
      defmodule Username do
        def sanitize(username) do
          case username do
            _ -> String.downcase(username)
          end
        end
      end
    SOLUTION
  end
end
