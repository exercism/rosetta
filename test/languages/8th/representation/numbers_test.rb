require "test_helper"

class EighthRepresentationNumbersTest < RosettaTest
  track "8th"

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit 1e3 ;
    SOLUTION
      : limit 1000.0 ;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit 0x1F ;
    SOLUTION
      : limit 31 ;
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit 1.50 ;
    SOLUTION
      : limit 1.5 ;
    SAME
  end

  def test_keeps_decimals_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : limit 1.0 ;
    SOLUTION
      : limit 1 ;
    DIFFERENT
  end

  def test_keeps_multipliers_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      : limit 1k ;
    SOLUTION
      : limit 1000 ;
    DIFFERENT
  end

  def test_treats_dollar_as_a_hex_prefix
    assert_same_representation <<~SOLUTION, <<~SAME
      : limit $ff ;
    SOLUTION
      : limit 255 ;
    SAME
  end
end
