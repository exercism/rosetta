require "test_helper"

class GDScriptRepresentationLiteralsTest < RosettaTest
  track "gdscript"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0b11
    SOLUTION
      var limit = 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1_000
    SOLUTION
      var limit = 1000
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = 'it\'s'
    SOLUTION
      var text = "it's"
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1e3
    SOLUTION
      var limit = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0x1F
    SOLUTION
      var limit = 31
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      var greeting = 'hello'
    SOLUTION
      var greeting = "hello"
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      var ratio = 1.50
    SOLUTION
      var ratio = 1.5
    SAME
  end

  def test_ignores_triple_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      var text = """hello"""
    SOLUTION
      var text = '''hello'''
    SAME
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var limit = 1.0
    SOLUTION
      var limit = 1
    DIFFERENT
  end

  def test_keeps_node_paths_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var node = $Player
    SOLUTION
      var node = $Enemy
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var limit = 1000
    SOLUTION
      var limit = 100
    DIFFERENT
  end

  def test_keeps_raw_strings_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = r"line\n"
    SOLUTION
      var text = "line\n"
    DIFFERENT
  end

  def test_keeps_string_names_apart_from_node_paths
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var name = &"player"
    SOLUTION
      var name = ^"player"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      func greet():
      	return "Hello"
    SOLUTION
      func greet():
      	return "Goodbye"
    DIFFERENT
  end

  def test_keeps_triple_quoted_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = """hello"""
    SOLUTION
      var text = "hello"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      var text = 'line\n'
    SOLUTION
      var text = 'line\\n'
    DIFFERENT
  end
end
