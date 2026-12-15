require "test_helper"

class UiuaSnippetRulesTest < RosettaTest
  track "uiua"

  def test_code_that_does_not_parse
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Total ← /+ (
    SOLUTION
      Total ← /+ (
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Hash ← @#
    SOLUTION
      Hash ← @#
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Tag ← "#1"
    SOLUTION
      Tag ← "#1"
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds up the items
      Total ← /+ # The sum
    SOLUTION
      Total ← /+
    SNIPPET
  end

  def test_combines_comments_blank_lines_and_trimming
    assert_snippet <<~SOLUTION, <<~SNIPPET

      # Leap year check.
      # The year is the argument.
      Leap ← ↧↥⊃(=0◿4)(↧≠0◿100 ⊸=0◿400) # the rule



      # done
    SOLUTION
      Leap ← ↧↥⊃(=0◿4)(↧≠0◿100 ⊸=0◿400)
    SNIPPET
  end

  def test_keeps_comment_markers_in_characters_and_strings_and_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      Hash ← @#   # the hash sign
      Tag ← "#1"  # a label

      # Counts the items.



      Count ← ⧻ # length
    SOLUTION
      Hash ← @#
      Tag ← "#1"

      Count ← ⧻
    SNIPPET
  end

  def test_removes_comments_between_bindings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      ~ "lib.ua" ~ Double
      # Adds one to every item.
      Inc ← +1

      # Doubles every item, then adds them up.
      Total ← /+ Double Inc   # the sum
      Double ↚ ×2 # private
    SOLUTION
      ~ "lib.ua" ~ Double
      Inc ← +1

      Total ← /+ Double Inc
      Double ↚ ×2
    SNIPPET
  end
end
