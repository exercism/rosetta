require "test_helper"

class ScalaRepresentationStringsTest < RosettaTest
  track "scala"

  def test_ignores_braces_around_interpolated_names
    assert_same_representation <<~SOLUTION, <<~SAME
      def greet(name: String) = s"Hello, $name!"
    SOLUTION
      def greet(name: String) = s"Hello, ${name}!"
    SAME
  end

  def test_ignores_braces_in_raw_interpolation
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      def pattern(name: String) = raw"a\d$name"
    SOLUTION
      def pattern(name: String) = raw"a\d${name}"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      val gap = "\t"
    SOLUTION
      val gap = "	"
    SAME
  end

  def test_ignores_triple_quotes_in_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      val pattern = raw"a\d"
    SOLUTION
      val pattern = raw"""a\d"""
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      val greeting = """hello"""
    SOLUTION
      val greeting = "hello"
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      val letter = "\u0041"
    SOLUTION
      val letter = "A"
    SAME
  end

  def test_keeps_backslashes_in_triple_quotes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      val gap = """\n"""
    SOLUTION
      val gap = "\n"
    DIFFERENT
  end

  def test_keeps_braces_around_interpolated_expressions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greet(user: User) = s"Hello, $user.name!"
    SOLUTION
      def greet(user: User) = s"Hello, ${user.name}!"
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val letter = "a"
    SOLUTION
      val letter = 'a'
    DIFFERENT
  end

  def test_keeps_escapes_in_interpolated_strings
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      def greet(name: String) = s"Say \"$name"
    SOLUTION
      def greet(name: String) = s"Say $name"
    DIFFERENT
  end

  def test_keeps_interpolators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greet(name: String) = s"Hello, $name!"
    SOLUTION
      def greet(name: String) = f"Hello, $name!"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val greeting = "hello"
    SOLUTION
      val greeting = "world"
    DIFFERENT
  end
end
