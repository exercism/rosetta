require "test_helper"

class CoffeescriptRepresentationStringsTest < RosettaTest
  track "coffeescript"

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'it\'s'
    SOLUTION
      text = "it's"
    SAME
  end

  def test_ignores_escaped_whitespace
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = 'a\tb'
    SOLUTION
      text = "a	b"
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      name = 'you'
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_triple_double_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      name = """you"""
    SOLUTION
      name = "you"
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      name = '''you'''
    SOLUTION
      name = "you"
    SAME
  end

  def test_keeps_heredocs_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text = '''
        a
        b
        '''
    SOLUTION
      text = 'a
        b'
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text = "hello #{name}"
    SOLUTION
      text = 'hello #{name}'
    DIFFERENT
  end

  def test_keeps_regexes_apart_from_strings
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      pattern = /a\/b/
    SOLUTION
      pattern = "a/b"
    DIFFERENT
  end
end
