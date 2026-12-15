require "test_helper"

class ElixirHighSchoolSweetheartAnalysisTest < RosettaTest
  track "elixir"
  exercise "high-school-sweetheart"

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule HighSchoolSweetheart do
        def first_letter(name), do: name |> String.trim() |> String.first()
        def initial(name), do: "#{name |> first_letter() |> String.upcase()}."
        def initials(full_name), do: full_name |> String.split() |> Enum.map_join(" ", &initial/1)

        def pair(full_name1, full_name2) do
          """
          #{initials(full_name1)} + #{initials(full_name2)}
          """
        end
      end
    SOLUTION
  end

  def test_initials_without_initial
    assert_comments ["elixir.high-school-sweetheart.function_reuse (actionable)"], <<~'SOLUTION'
      defmodule HighSchoolSweetheart do
        def initials(full_name) do
          full_name |> String.split() |> Enum.map_join(" ", &String.first/1)
        end

        def pair(full_name1, full_name2) do
          """
          #{initials(full_name1)} + #{initials(full_name2)}
          """
        end
      end
    SOLUTION
  end

  def test_pair_without_multiline_string
    assert_comments ["elixir.high-school-sweetheart.multiline_string (actionable)"], <<~'SOLUTION'
      defmodule HighSchoolSweetheart do
        def pair(full_name1, full_name2) do
          "#{initials(full_name1)} + #{initials(full_name2)}\n"
        end
      end
    SOLUTION
  end
end
