require "test_helper"

class FactorRepresentationRulesTest < RosettaTest
  track "factor"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      : double ( n -- m ) 2 *
        [ "unclosed ;
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ! Gives the answer
      : answer ( -- n ) 42 ; ! always
    SOLUTION
      : answer ( -- n ) 42 ;
    SAME
  end

  def test_drops_shebang
    assert_same_representation <<~SOLUTION, <<~SAME
      #! Gives the answer
      : answer ( -- n ) 42 ;
    SOLUTION
      : answer ( -- n ) 42 ;
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      USE: math
      : double ( n -- m ) 2 * ;
    SOLUTION
      : double ( n -- m ) 2 * ;
    SAME
  end

  def test_drops_using_over_several_lines
    assert_same_representation <<~SOLUTION, <<~SAME
      USING: kernel
          math
          sequences ;
      : double ( n -- m ) 2 * ;
    SOLUTION
      : double ( n -- m ) 2 * ;
    SAME
  end

  def test_drops_using
    assert_same_representation <<~SOLUTION, <<~SAME
      USING: kernel math ;
      : double ( n -- m ) 2 * ;
    SOLUTION
      : double ( n -- m ) 2 * ;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit ( -- n ) 1,000 ;
    SOLUTION
      : limit ( -- n ) 1000 ;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit ( -- n ) 1e3 ;
    SOLUTION
      : limit ( -- n ) 1000.0 ;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit ( -- n ) 0x1F ;
    SOLUTION
      : limit ( -- n ) 31 ;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      : double ( n -- m )
          2 * ;
    SOLUTION
      :   double ( n -- m ) 2 * ;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      : price ( -- n ) 1.50 ;
    SOLUTION
      : price ( -- n ) 1.5 ;
    SAME
  end

  def test_ignores_underscores_in_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit ( -- n ) 1_000 ;
    SOLUTION
      : limit ( -- n ) 1000 ;
    SAME
  end

  def test_keeps_binary_numbers_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : limit ( -- n ) 0b101 ;
    SOLUTION
      : limit ( -- n ) 5 ;
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : greeting ( -- s ) "Hello! World" ;
    SOLUTION
      : greeting ( -- s ) "Hello" ;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : price ( -- n ) 1 ;
    SOLUTION
      : price ( -- n ) 1.0 ;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : price ( -- n ) 1.5 ;
    SOLUTION
      : price ( -- n ) 1.25 ;
    DIFFERENT
  end

  def test_keeps_octal_numbers_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : limit ( -- n ) 0o17 ;
    SOLUTION
      : limit ( -- n ) 15 ;
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : greeting ( -- s ) "Hello" ;
    SOLUTION
      : greeting ( -- s ) "Goodbye" ;
    DIFFERENT
  end

  def test_keeps_the_order_of_words
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : step ( n -- m ) 1 + 2 * ;
    SOLUTION
      : step ( n -- m ) 2 * 1 + ;
    DIFFERENT
  end

  def test_keeps_the_shape_of_the_stack_effect
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : swap-items ( a -- b ) ;
    SOLUTION
      : swap-items ( a b -- ) ;
    DIFFERENT
  end
end
