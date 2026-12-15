require "test_helper"

class SwiftRepresentationStringsTest < RosettaTest
  track "swift"

  def test_ignores_brackets_in_interpolations
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      func show(count: Int) -> String { "Count: \((count))" }
    SOLUTION
      func show(count: Int) -> String { "Count: \(count)" }
    SAME
  end

  def test_ignores_indentation_of_multi_line_strings
    assert_same_representation <<~SOLUTION, <<~'SAME'
      let greeting = """
          hello
            world
          """
    SOLUTION
      let greeting = "hello\n  world"
    SAME
  end

  def test_ignores_multi_line_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = """
          hello
          """
    SOLUTION
      let greeting = "hello"
    SAME
  end

  def test_ignores_raw_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      func greet(name: String) -> String { #"Hello, \#(name)!"# }
    SOLUTION
      func greet(name: String) -> String { "Hello, \(name)!" }
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      let greeting = #"hello"#
    SOLUTION
      let greeting = "hello"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let gap = "a\tb"
    SOLUTION
      let gap = "a	b"
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      let letter = "\u{41}"
    SOLUTION
      let letter = "A"
    SAME
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      func show(count: Int) -> String { "Count: \(count)" }
    SOLUTION
      func show(count: Int) -> String { "Count: (count)" }
    DIFFERENT
  end

  def test_keeps_raw_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      let gap = #"\n"#
    SOLUTION
      let gap = "\n"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      let greeting = "hello"
    SOLUTION
      let greeting = "world"
    DIFFERENT
  end
end
