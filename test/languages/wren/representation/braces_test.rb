require "test_helper"

class WrenRepresentationBracesTest < RosettaTest
  track "wren"

  def test_adds_braces_to_else_if
    assert_same_representation <<~SOLUTION, <<~SAME
      if (ready) { System.print(1) } else if (waiting) { System.print(2) }
    SOLUTION
      if (ready) { System.print(1) } else { if (waiting) { System.print(2) } }
    SAME
  end

  def test_adds_braces_to_else
    assert_same_representation <<~SOLUTION, <<~SAME
      if (ready) { System.print(1) } else System.print(2)
    SOLUTION
      if (ready) { System.print(1) } else { System.print(2) }
    SAME
  end

  def test_adds_braces_to_for
    assert_same_representation <<~SOLUTION, <<~SAME
      for (item in items) System.print(item)
    SOLUTION
      for (item in items) { System.print(item) }
    SAME
  end

  def test_adds_braces_to_if
    assert_same_representation <<~SOLUTION, <<~SAME
      if (ready) System.print(1)
    SOLUTION
      if (ready) { System.print(1) }
    SAME
  end

  def test_adds_braces_to_while
    assert_same_representation <<~SOLUTION, <<~SAME
      while (ready) System.print(1)
    SOLUTION
      while (ready) { System.print(1) }
    SAME
  end

  def test_keeps_bodies_with_more_statements_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if (ready) { System.print(1) }
    SOLUTION
      if (ready) {
        System.print(1)
        System.print(2)
      }
    DIFFERENT
  end
end
