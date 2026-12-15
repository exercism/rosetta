require "test_helper"

class CFMLRepresentationLiteralsTest < RosettaTest
  track "cfml"

  def test_ignores_doubled_double_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      text = "say ""hi""";
    SOLUTION
      text = 'say "hi"';
    SAME
  end

  def test_ignores_doubled_hashes
    assert_same_representation <<~SOLUTION, <<~SAME
      price = "5##";
    SOLUTION
      price = '5##';
    SAME
  end

  def test_ignores_doubled_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      text = 'it''s';
    SOLUTION
      text = "it's";
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 1000.0;
    SOLUTION
      limit = 1e3;
    SAME
  end

  def test_ignores_hashes_around_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return #number# * 2;
      }
    SAME
  end

  def test_ignores_leading_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      limit = 10;
    SOLUTION
      limit = 010;
    SAME
  end

  def test_ignores_quote_style
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = "hello";
    SOLUTION
      greeting = 'hello';
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      rate = 1.5;
    SOLUTION
      rate = 1.50;
    SAME
  end

  def test_keeps_case_of_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "Hello";
    SOLUTION
      greeting = "hello";
    DIFFERENT
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      rate = 1;
    SOLUTION
      rate = 1.0;
    DIFFERENT
  end

  def test_keeps_expressions_in_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greeting = "hello #name#";
    SOLUTION
      greeting = "hello name";
    DIFFERENT
  end

  def test_keeps_quoted_struct_keys_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      person = {"name" = "Rex"};
    SOLUTION
      person = {name = "Rex"};
    DIFFERENT
  end
end
