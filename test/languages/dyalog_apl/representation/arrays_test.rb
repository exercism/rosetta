require "test_helper"

class DyalogAplRepresentationArraysTest < RosettaTest
  track "dyalog-apl"

  def test_keeps_array_notation_of_one_item_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items←(1 ⋄)
    SOLUTION
      items←1
    DIFFERENT
  end

  def test_keeps_namespaces_in_array_notation_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items←(first:1 ⋄ second:2)
    SOLUTION
      items←(1 ⋄ 2)
    DIFFERENT
  end

  def test_reads_array_notation_with_line_breaks_around_its_items
    assert_same_representation <<~SOLUTION, <<~SAME
      items←(1 2 ⋄)
    SOLUTION
      items←(
        1 2
      )
    SAME
  end

  def test_treats_line_breaks_in_array_notation_as_diamonds
    assert_same_representation <<~SOLUTION, <<~SAME
      items←(1 2 ⋄ 3 4)
    SOLUTION
      items←(1 2
      3 4)
    SAME
  end
end
