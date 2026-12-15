require "test_helper"

class RocRepresentationStringsTest < RosettaTest
  track "roc"

  def test_ignores_indentation_of_multi_line_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      text =
          \\one
          \\two
    SOLUTION
      text =
        \\one
        \\two
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "a\tb\n"
    SOLUTION
      text = "a	b
      "
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "\u(41)"
    SOLUTION
      text = "A"
    SAME
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "a"
    SOLUTION
      text = "A"
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      letter = 'a'
    SOLUTION
      letter = "a"
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "hi ${name}"
    SOLUTION
      text = "hi name"
    DIFFERENT
  end

  def test_keeps_multi_line_strings_apart_from_strings
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text =
          \\one
    SOLUTION
      text = "one"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "hello"
    SOLUTION
      text = "world"
    DIFFERENT
  end

  def test_keeps_the_code_in_interpolations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = "hi ${first}"
    SOLUTION
      text = "hi ${second}"
    DIFFERENT
  end

  def test_keeps_the_lines_of_multi_line_strings_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text =
          \\one
          \\two
    SOLUTION
      text =
          \\one two
    DIFFERENT
  end
end
