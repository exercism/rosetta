require "test_helper"

class ElixirDnaEncodingAnalysisTest < RosettaTest
  track "elixir"
  exercise "dna-encoding"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule DNA do
        def encode(dna), do: do_encode(dna, <<>>)

        defp do_encode([], acc), do: acc
        defp do_encode([n | rest], acc), do: do_encode(rest, <<acc::bitstring, n::4>>)
      end
    SOLUTION
  end

  def test_recursion_without_a_tail_call
    expected = [
      [
        "elixir.dna-encoding.use_tail_call_recursion (essential)",
        { non_tail_call_recursive_functions: "`encode/1`", tail_call_recursive_functions: "none" }
      ]
    ]
    assert_comments expected, <<~SOLUTION
      defmodule DNA do
        def encode([]), do: <<>>
        def encode([n | rest]), do: <<n::4, encode(rest)::bitstring>>
      end
    SOLUTION
  end

  def test_uses_enum_map
    assert_comments ["elixir.dna-encoding.use_recursion (essential)"], <<~SOLUTION
      defmodule DNA do
        def encode(dna), do: Enum.map(dna, &encode_nucleotide/1)
      end
    SOLUTION
  end
end
