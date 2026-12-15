require "test_helper"

class ElixirChessboardAnalysisTest < RosettaTest
  track "elixir"
  exercise "chessboard"

  def test_expected_solution
    assert_comments [], <<~SOLUTION
      defmodule Chessboard do
        def rank_range, do: 1..8
        def file_range, do: ?A..?H
        def ranks, do: Enum.to_list(rank_range())
        def files, do: Enum.map(file_range(), &<<&1>>)
      end
    SOLUTION
  end

  def test_files_with_charlists
    assert_comments ["elixir.chessboard.change_codepoint_to_string_directly (actionable)"], <<~SOLUTION
      defmodule Chessboard do
        def file_range, do: ?A..?H
        def files, do: Enum.map(file_range(), &to_string([&1]))
      end
    SOLUTION
  end

  def test_files_without_file_range
    assert_comments ["elixir.chessboard.function_reuse (actionable)"], <<~SOLUTION
      defmodule Chessboard do
        def file_range, do: ?A..?H
        def files, do: Enum.map(?A..?H, &<<&1>>)
      end
    SOLUTION
  end

  def test_ranks_without_rank_range
    assert_comments ["elixir.chessboard.function_reuse (actionable)"], <<~SOLUTION
      defmodule Chessboard do
        def rank_range, do: 1..8
        def file_range, do: ?A..?H
        def ranks, do: Enum.to_list(1..8)
        def files, do: Enum.map(file_range(), &<<&1>>)
      end
    SOLUTION
  end
end
