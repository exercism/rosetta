require "test_helper"

class ElixirSieveAnalysisTest < RosettaTest
  track "elixir"
  exercise "sieve"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Sieve do
        def primes_to(limit), do: cross_out(Enum.to_list(2..limit), [])
      end
    SOLUTION
  end

  def test_uses_division
    assert_comments ["elixir.sieve.do_not_use_div_rem (essential)"], <<~SOLUTION
      defmodule Sieve do
        def half(number), do: number / 2
      end
    SOLUTION
  end

  def test_uses_rem
    assert_comments ["elixir.sieve.do_not_use_div_rem (essential)"], <<~SOLUTION
      defmodule Sieve do
        def prime?(number, divisor), do: rem(number, divisor) != 0
      end
    SOLUTION
  end
end
