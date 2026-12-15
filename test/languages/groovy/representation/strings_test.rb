require "test_helper"

class GroovyRepresentationStringsTest < RosettaTest
  track "groovy"

  def test_ignores_braces_around_interpolations
    assert_same_representation <<~SOLUTION, <<~SAME
      def text = "hello ${name}"
    SOLUTION
      def text = "hello $name"
    SAME
  end

  def test_ignores_braces_around_property_interpolations
    assert_same_representation <<~SOLUTION, <<~SAME
      def text = "hello ${person.name}"
    SOLUTION
      def text = "hello $person.name"
    SAME
  end

  def test_ignores_dollar_slashy_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      def name = $/you/$
    SOLUTION
      def name = "you"
    SAME
  end

  def test_ignores_escaped_dollars
    assert_same_representation <<~'SOLUTION', <<~SAME
      def text = "cost \$5"
    SOLUTION
      def text = 'cost $5'
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      def text = 'it\'s'
    SOLUTION
      def text = "it's"
    SAME
  end

  def test_ignores_escaped_slashes_in_slashy_strings
    assert_same_representation <<~'SOLUTION', <<~SAME
      def path = /a\/b/
    SOLUTION
      def path = 'a/b'
    SAME
  end

  def test_ignores_escaped_whitespace
    assert_same_representation <<~'SOLUTION', <<~SAME
      def text = 'a\tb'
    SOLUTION
      def text = "a	b"
    SAME
  end

  def test_ignores_map_key_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      def point = [row: 1]
    SOLUTION
      def point = ['row': 1]
    SAME
  end

  def test_ignores_named_argument_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      move(row: 1)
    SOLUTION
      move('row': 1)
    SAME
  end

  def test_ignores_octal_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      def letter = "\101"
    SOLUTION
      def letter = "A"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      def name = 'you'
    SOLUTION
      def name = "you"
    SAME
  end

  def test_ignores_slashy_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      def name = /you/
    SOLUTION
      def name = "you"
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      def name = '''you'''
    SOLUTION
      def name = """you"""
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      def letter = "\u0041"
    SOLUTION
      def letter = "A"
    SAME
  end

  def test_keeps_backslashes_in_slashy_strings
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      def pattern = /\d/
    SOLUTION
      def pattern = '\d'
    DIFFERENT
  end

  def test_keeps_interpolation_position_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text = "a$name"
    SOLUTION
      def text = "${name}a"
    DIFFERENT
  end

  def test_keeps_method_calls_in_interpolations
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text = "hello ${person.name()}"
    SOLUTION
      def text = "hello $person.name()"
    DIFFERENT
  end

  def test_keeps_single_and_double_quoted_interpolation_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text = "hello $name"
    SOLUTION
      def text = 'hello $name'
    DIFFERENT
  end
end
