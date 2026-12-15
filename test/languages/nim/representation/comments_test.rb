require "test_helper"

class NimRepresentationCommentsTest < RosettaTest
  track "nim"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #[ Adds two numbers ]#
      proc add(left, right: int): int =
        #[ Returns the sum. ]#
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SAME
  end

  def test_drops_block_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ##[ Adds two numbers ]##
      proc add(left, right: int): int =
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      proc add(left, right: int): int =
        left + right # The sum
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ## Adds two numbers.
      proc add(left, right: int): int =
        ## Returns the sum.
        left + right
    SOLUTION
      proc add(left, right: int): int =
        left + right
    SAME
  end
end
