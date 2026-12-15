require "test_helper"

class RedRepresentationRulesTest < RosettaTest
  track "red"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      double: func [n [n * 2]
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ; Doubles a number
      double: func [n] [
      	n * 2 ; twice
      ]
    SOLUTION
      double: func [n] [
      	n * 2
      ]
    SAME
  end

  def test_ignores_a_plus_sign_on_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit: +1
    SOLUTION
      limit: 1
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      limit: 1'000
    SOLUTION
      limit: 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit: 1e3
    SOLUTION
      limit: 1000.0
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      double: func [n] [
      	n * 2
      ]
    SOLUTION
      double: func [n]   [n * 2]
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      price: 1.50
    SOLUTION
      price: 1.5
    SAME
  end

  def test_keeps_binary_values_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      mask: #{FF}
    SOLUTION
      mask: #{00}
    DIFFERENT
  end

  def test_keeps_blocks_apart_from_parens
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pair: [left right]
    SOLUTION
      pair: (left right)
    DIFFERENT
  end

  def test_keeps_braced_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting: {Hello}
    SOLUTION
      greeting: {Goodbye}
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      initial: #"a"
    SOLUTION
      initial: #"b"
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      separator: "a;b"
    SOLUTION
      separator: "a"
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      price: 1
    SOLUTION
      price: 1.0
    DIFFERENT
  end

  def test_keeps_nested_blocks_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pair: [left right]
    SOLUTION
      pair: [left [right]]
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      price: 1.5
    SOLUTION
      price: 1.25
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next: func [n] [n + 1]
    SOLUTION
      next: func [n] [n - 1]
    DIFFERENT
  end

  def test_keeps_percentages_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rate: 50%
    SOLUTION
      rate: 50
    DIFFERENT
  end

  def test_keeps_refinements_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double: func [n /local result] [result: n * 2]
    SOLUTION
      double: func [n /extra result] [result: n * 2]
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting: "Hello"
    SOLUTION
      greeting: "Goodbye"
    DIFFERENT
  end

  def test_keeps_the_header
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Red [Needs: 'View]
      print 1
    SOLUTION
      Red [Needs: 'Parse]
      print 1
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      print 1
      print 2
    SOLUTION
      print 2
      print 1
    DIFFERENT
  end

  def test_keeps_urls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      home: http://one.example.com
    SOLUTION
      home: http://two.example.com
    DIFFERENT
  end
end
