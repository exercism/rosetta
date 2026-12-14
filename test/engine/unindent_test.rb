require "test_helper"

class UnindentTest < Minitest::Test
  def unindent(lines) = Rosetta::Engine::Unindent.(lines)

  def test_removes_the_indentation_that_every_line_has
    assert_equal ["F←{\n", "  ⍵\n", "}\n"], unindent(["    F←{\n", "      ⍵\n", "    }\n"])
  end

  def test_ignores_blank_lines
    assert_equal ["a\n", "\n", " b\n"], unindent(["  a\n", "\n", "   b\n"])
  end

  def test_keeps_lines_that_share_no_indentation
    assert_equal ["a\n", "  b\n"], unindent(["a\n", "  b\n"])
  end

  def test_removes_only_the_tabs_and_spaces_that_every_line_starts_with
    assert_equal ["a {\n", "\tb\n"], unindent(["\ta {\n", "\t\tb\n"])
    assert_equal ["\ta\n", "    b\n"], unindent(["\ta\n", "    b\n"])
    assert_equal ["  a\n", "\tb\n"], unindent(["    a\n", "  \tb\n"])
  end

  def test_gives_no_lines_for_no_lines
    assert_empty unindent([])
  end
end
