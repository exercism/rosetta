require "test_helper"

class NimRepresentationStringsTest < RosettaTest
  track "nim"

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let tag = "#one"
    SOLUTION
      let tag = "one"
    DIFFERENT
  end

  def test_keeps_escapes_as_written
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      let letter = "\x41"
    SOLUTION
      let letter = "A"
    DIFFERENT
  end

  def test_keeps_format_interpolations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = fmt"Hello, {name}!"
    SOLUTION
      let greeting = fmt"Hello, {other}!"
    DIFFERENT
  end

  def test_keeps_format_specifiers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let padded = fmt"{count:>3}"
    SOLUTION
      let padded = fmt"{count:<3}"
    DIFFERENT
  end

  def test_keeps_format_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = fmt"Hello"
    SOLUTION
      let greeting = "Hello"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = "Hello"
    SOLUTION
      let greeting = "Hi"
    DIFFERENT
  end

  def test_treats_fmt_and_ampersand_strings_as_the_same
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = fmt"Hello, {name}!"
    SOLUTION
      let greeting = &"Hello, {name}!"
    SAME
  end
end
