require "test_helper"

class ElixirCaptainsLogAnalysisTest < RosettaTest
  track "elixir"
  exercise "captains-log"

  def test_allows_format_stardate_with_float_to_binary
    assert_comments [], <<~SOLUTION
      defmodule CaptainsLog do
        def format_stardate(stardate), do: :erlang.float_to_binary(stardate, decimals: 1)
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~'SOLUTION'
      defmodule CaptainsLog do
        @planetary_classes ["D", "H", "J", "K", "L", "M", "N", "R", "T", "Y"]

        def random_planet_class, do: Enum.random(@planetary_classes)
        def random_ship_registry_number, do: "NCC-#{Enum.random(1000..9999)}"
        def random_stardate, do: 41_000.0 + :rand.uniform() * 1000
        def format_stardate(stardate), do: to_string(:io_lib.format("~.1f", [stardate]))
      end
    SOLUTION
  end

  def test_format_stardate_without_erlang
    assert_comments ["elixir.captains-log.use_erlang (essential)"], <<~SOLUTION
      defmodule CaptainsLog do
        def format_stardate(stardate), do: Float.to_string(stardate)
      end
    SOLUTION
  end

  def test_registry_number_without_enum_random
    assert_comments ["elixir.captains-log.use_enum_random (essential)"], <<~'SOLUTION'
      defmodule CaptainsLog do
        def random_ship_registry_number, do: "NCC-#{:rand.uniform(9000) + 999}"
      end
    SOLUTION
  end

  def test_stardate_with_deprecated_random_module
    assert_comments ["elixir.solution.deprecated_random_module (actionable)"], <<~SOLUTION
      defmodule CaptainsLog do
        def random_stardate, do: :random.uniform() * 1000 + 41_000
      end
    SOLUTION
  end

  def test_stardate_with_enum_random
    assert_comments ["elixir.captains-log.do_not_use_enum_random (essential)"], <<~SOLUTION
      defmodule CaptainsLog do
        def random_stardate, do: Enum.random(41_000..42_000)
      end
    SOLUTION
  end

  def test_stardate_with_uniform_real
    assert_comments ["elixir.captains-log.do_not_use_rand_uniform_real (essential)"], <<~SOLUTION
      defmodule CaptainsLog do
        def random_stardate, do: :rand.uniform_real() * 1000 + 41_000
      end
    SOLUTION
  end

  def test_stardate_without_rand_uniform
    assert_comments ["elixir.captains-log.use_rand_uniform (essential)"], <<~SOLUTION
      defmodule CaptainsLog do
        def random_stardate, do: 41_000.0
      end
    SOLUTION
  end
end
