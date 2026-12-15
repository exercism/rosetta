require "test_helper"

class YAMLScriptRepresentationRulesTest < RosettaTest
  track "yamlscript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      defn add(left right): (left + right
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds two numbers
      defn add(left right): left + right # The sum
    SOLUTION
      defn add(left right): left + right
    SAME
  end

  def test_drops_the_version_tag
    assert_same_representation <<~SOLUTION, <<~SAME
      !YS-v0
      limit =: 10
    SOLUTION
      !yamlscript/v0
      limit =: 10
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use: clojure.string
      limit =: 10
    SOLUTION
      limit =: 10
    SAME
  end

  def test_ignores_brackets_around_a_chain_of_one_operator
    assert_same_representation <<~SOLUTION, <<~SAME
      valid =: (1 <= size <= 3)
    SOLUTION
      valid =: 1 <= size <= 3
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      leap =: (year % 4) == 0
    SOLUTION
      leap =: year % 4 == 0
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1e3
    SOLUTION
      rate =: 1000.0
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      defn add(left right): left + right
    SOLUTION
      defn add(left right):
        left + right
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      limit =: 017
    SOLUTION
      limit =: 15
    SAME
  end

  def test_ignores_quote_style_around_dollar_amounts
    assert_same_representation <<~SOLUTION, <<~SAME
      price =: "Costs $1"
    SOLUTION
      price =: 'Costs $1'
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~'SOLUTION', <<~SAME
      words =: ["one" 'It''s' "\"two\""]
    SOLUTION
      words =: ['one' "It's" '"two"']
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate =: 1.50
    SOLUTION
      rate =: 1.5
    SAME
  end

  def test_keeps_brackets_inside_a_chain_of_one_operator
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: (one + two) + three
    SOLUTION
      total =: one + two + three
    DIFFERENT
  end

  def test_keeps_calls_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      size =: (start)
    SOLUTION
      size =: start
    DIFFERENT
  end

  def test_keeps_cond_tests_apart_from_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      cond:
        ready: one
        empty: two
    SOLUTION
      =>: cond((ready one) (empty two))
    DIFFERENT
  end

  def test_keeps_data_after_two_colons
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defn colors()::
        first: red
    SOLUTION
      defn colors():
        first: red
    DIFFERENT
  end

  def test_keeps_escapes_in_single_quotes_as_written
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      text =: 'one\ntwo'
    SOLUTION
      text =: "one\ntwo"
    DIFFERENT
  end

  def test_keeps_fields_apart_from_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: car.wheels
    SOLUTION
      total =: car.wheels()
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      limit =: 1.0
    SOLUTION
      limit =: 1
    DIFFERENT
  end

  def test_keeps_nested_calls
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      size =: add(count(items))
    SOLUTION
      size =: add(count items)
    DIFFERENT
  end

  def test_keeps_operators_apart_from_calls_of_the_operator
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total =: one + two
    SOLUTION
      total =: (+ one two)
    DIFFERENT
  end

  def test_keeps_other_escapes_as_written
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      letter =: "\x41"
    SOLUTION
      letter =: "A"
    DIFFERENT
  end

  def test_keeps_private_functions_apart_from_public_ones
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defn- one(): 1
    SOLUTION
      defn one(): 1
    DIFFERENT
  end

  def test_keeps_strings_with_a_sign_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: +"one"
    SOLUTION
      text =: "one"
    DIFFERENT
  end

  def test_keeps_strings_with_names_in_them_apart_from_plain_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      text =: "Hello $name"
    SOLUTION
      text =: 'Hello $name'
    DIFFERENT
  end

  def test_keeps_the_operator
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      defn change(number): number + 1
    SOLUTION
      defn change(number): number - 1
    DIFFERENT
  end

  def test_reads_escapes_in_double_quotes
    assert_representation <<~'SOLUTION', <<~'REPRESENTATION'
      text =: "one\\two\tthree\nfour"
    SOLUTION
      (source_file
        (assignment PLACEHOLDER_1 = "one\\two\tthree\nfour"))

      PLACEHOLDER_1: text
    REPRESENTATION
  end
end
