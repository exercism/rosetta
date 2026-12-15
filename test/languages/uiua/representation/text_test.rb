require "test_helper"

class UiuaRepresentationTextTest < RosettaTest
  track "uiua"

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      Label ← "a\sb"
    SOLUTION
      Label ← "a b"
    SAME
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Label ← @a
    SOLUTION
      Label ← "a"
    DIFFERENT
  end

  def test_keeps_format_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Label ← $"a"
    SOLUTION
      Label ← "a"
    DIFFERENT
  end

  def test_keeps_holes_in_format_strings_apart_from_escaped_ones
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      Label ← $"_ \_"
    SOLUTION
      Label ← $"_ _"
    DIFFERENT
  end

  def test_keeps_spaces_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Label ← "a b"
    SOLUTION
      Label ← "ab"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      Label ← "a\x41"
    SOLUTION
      Label ← "aA"
    DIFFERENT
  end

  def test_reads_escapes_in_characters
    assert_same_representation <<~'SOLUTION', "Space ← @ \n"
      Space ← @\s
    SOLUTION
  end
end
