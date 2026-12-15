require "test_helper"

class ElixirFileSnifferAnalysisTest < RosettaTest
  track "elixir"
  exercise "file-sniffer"

  def test_bitstring_without_a_type
    assert_comments ["elixir.file-sniffer.use_bitstring (essential)"], <<~SOLUTION
      defmodule FileSniffer do
        def type_from_binary(<<0x7F, 0x45, 0x4C, 0x46>>), do: "application/octet-stream"
      end
    SOLUTION
  end

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule FileSniffer do
        def type_from_binary(<<0x7F, 0x45, 0x4C, 0x46, _::binary>>), do: "application/octet-stream"
      end
    SOLUTION
  end

  def test_no_bitstring
    assert_comments ["elixir.file-sniffer.use_bitstring (essential)"], <<~SOLUTION
      defmodule FileSniffer do
        @spec type_from_binary(binary) :: String.t()
        def type_from_binary(file), do: binary_part(file, 0, 4)
      end
    SOLUTION
  end
end
