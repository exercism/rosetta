require "test_helper"

class ElixirBasketballWebsiteAnalysisTest < RosettaTest
  track "elixir"
  exercise "basketball-website"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule BasketballWebsite do
        def extract_from_path(data, path) do
          path |> String.split(".") |> Enum.reduce(data, &(&2[&1]))
        end

        def get_in_path(data, path), do: get_in(data, String.split(path, "."))
      end
    SOLUTION
  end

  def test_no_get_in_in_get_in_path
    assert_comments ["elixir.basketball-website.get_in (essential)"], <<~SOLUTION
      defmodule BasketballWebsite do
        def get_in_path(data, path), do: data[path]
      end
    SOLUTION
  end

  def test_uses_get_in_in_extract_from_path
    assert_comments ["elixir.basketball-website.get_in (essential)"], <<~SOLUTION
      defmodule BasketballWebsite do
        def extract_from_path(data, path), do: get_in(data, String.split(path, "."))
      end
    SOLUTION
  end

  def test_uses_map_get
    assert_comments ["elixir.basketball-website.no_map (essential)"], <<~SOLUTION
      defmodule BasketballWebsite do
        def extract_from_path(data, path) do
          path |> String.split(".") |> Enum.reduce(data, &Map.get(&2, &1))
        end
      end
    SOLUTION
  end
end
