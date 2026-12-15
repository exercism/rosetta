require "test_helper"

class RakuRepresentationModifiersTest < RosettaTest
  track "raku"

  def test_keeps_if_apart_from_unless
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      say $value if $ready;
    SOLUTION
      say $value unless $ready;
    DIFFERENT
  end

  def test_treats_for_modifiers_as_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      say $_ for @items;
    SOLUTION
      for @items { say $_ }
    SAME
  end

  def test_treats_if_modifiers_as_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      say $value if $ready;
    SOLUTION
      if $ready { say $value }
    SAME
  end

  def test_treats_unless_modifiers_as_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      say $value unless $ready;
    SOLUTION
      unless $ready { say $value }
    SAME
  end
end
