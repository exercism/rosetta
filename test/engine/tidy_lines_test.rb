require "test_helper"

class TidyLinesTest < Minitest::Test
  def tidy(lines) = Rosetta::Engine::TidyLines.(lines)

  def test_drops_nil_lines_and_blank_lines_at_the_top
    assert_equal %W[a\n b\n], tidy(["\n", " \n", "a\n", nil, "b\n"])
  end

  def test_turns_each_run_of_blank_lines_into_one
    assert_equal %W[a\n \n b\n], tidy(["a\n", "\n", nil, "  \n", "b\n"])
  end

  def test_drops_blank_lines_after_lines_removed_straight_after_a_block_opener
    assert_equal ["a\n", " b\n"], tidy(["a\n", nil, nil, "\n", " \n", " b\n"])
  end

  def test_keeps_one_blank_line_after_lines_removed_straight_after_code_at_the_same_depth
    assert_equal %W[a\n \n b\n], tidy(["a\n", nil, "\n", "b\n"])
  end

  def test_keeps_one_blank_line_where_removed_lines_had_blank_lines_around_them
    assert_equal ["a\n", "\n", " b\n"], tidy(["a\n", "\n", nil, "\n", " b\n"])
  end
end
