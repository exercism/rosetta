require "test_helper"

class WrenRepresentationDroppedTest < RosettaTest
  track "wren"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* The count */
      var count = 1
    SOLUTION
      var count = 1
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // The count
      var count = 1 // One
    SOLUTION
      var count = 1
    SAME
  end

  def test_drops_imports_with_names
    assert_same_representation <<~SOLUTION, <<~SAME
      import "random" for Random, Other
      System.print(1)
    SOLUTION
      System.print(1)
    SAME
  end

  def test_drops_imports_without_names
    assert_same_representation <<~SOLUTION, <<~SAME
      import "meta"
      System.print(1)
    SOLUTION
      System.print(1)
    SAME
  end

  def test_drops_nested_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* The /* inner */ count */
      var count = 1
    SOLUTION
      var count = 1
    SAME
  end
end
