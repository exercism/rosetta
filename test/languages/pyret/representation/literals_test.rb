require "test_helper"

class PyretRepresentationLiteralsTest < RosettaTest
  track "pyret"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 1
    SOLUTION
      rate = 1.0
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "say \"hi\""
    SOLUTION
      text = 'say "hi"'
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1000
    SOLUTION
      limit = 1e3
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = "hello"
    SOLUTION
      greeting = 'hello'
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      text = "a\tb"
    SOLUTION
      text = "a	b"
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 0.5
    SOLUTION
      rate = 0.50
    SAME
  end

  def test_ignores_triple_backtick_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      text = "hello"
    SOLUTION
      text = ```  hello  ```
    SAME
  end

  def test_keeps_fractions_apart_from_decimals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rate = 1/2
    SOLUTION
      rate = 0.5
    DIFFERENT
  end

  def test_keeps_negative_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      offset = -1
    SOLUTION
      offset = 1
    DIFFERENT
  end

  def test_keeps_strings_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = "1"
    SOLUTION
      count = 1
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "hello"
    SOLUTION
      greeting = "goodbye"
    DIFFERENT
  end

  def test_keeps_true_apart_from_false
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ready = true
    SOLUTION
      ready = false
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = "a\x41"
    SOLUTION
      text = "aA"
    DIFFERENT
  end
end
