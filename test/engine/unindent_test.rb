require "test_helper"

class UnindentTest < Minitest::Test
  def unindent(lines) = Rosetta::Engine::Unindent.(lines)

  def test_removes_the_indentation_that_every_line_has
    assert_equal ["F←{\n", "  ⍵\n", "}\n"], unindent(["    F←{\n", "      ⍵\n", "    }\n"])
  end

  def test_ignores_nil_and_blank_lines
    assert_equal [nil, "a\n", "\n", " b\n"], unindent([nil, "  a\n", "\n", "   b\n"])
  end

  def test_keeps_lines_that_share_no_indentation
    assert_equal ["a\n", "  b\n"], unindent(["a\n", "  b\n"])
  end
end
