require "test_helper"

class VBNetRepresentationNumbersTest < RosettaTest
  track "vbnet"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = .5
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 0.5
          End Sub
      End Module
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &B11
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 3
          End Sub
      End Module
    SAME
  end

  def test_ignores_case_of_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &h1f
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = &H1F
          End Sub
      End Module
    SAME
  end

  def test_ignores_case_of_number_letters
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = 10L + 8D
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 10l + 8.0d
          End Sub
      End Module
    SAME
  end

  def test_ignores_digit_separators_in_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &B1_1
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = &B11
          End Sub
      End Module
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = 1_000
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1000
          End Sub
      End Module
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = 1E3
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1000.0
          End Sub
      End Module
    SAME
  end

  def test_ignores_hexadecimal_numbers_beyond_32_bits
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &H100000000
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 4294967296
          End Sub
      End Module
    SAME
  end

  def test_ignores_hexadecimal_numbers_up_to_the_largest_integer
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &H7FFFFFFF
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 2147483647
          End Sub
      End Module
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &H1F
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 31
          End Sub
      End Module
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &O17
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 15
          End Sub
      End Module
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = 1.50
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1.5
          End Sub
      End Module
    SAME
  end

  def test_keeps_decimals_apart_from_doubles
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = 1.5
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1.5D
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = 1
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 1.0
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_integer_hex_apart_from_long_hex
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = &HFFFFFFFF
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = &HFFFFFFFFFFFFFFFF
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_longs_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = 10
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 10L
          End Sub
      End Module
    DIFFERENT
  end

  def test_keeps_negative_hex_apart_from_large_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Module Maths
          Sub Run()
              total = &HFFFFFFFF
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = 4294967295
          End Sub
      End Module
    DIFFERENT
  end

  def test_treats_hexadecimal_numbers_with_the_top_bit_as_negative
    assert_same_representation <<~SOLUTION, <<~SAME
      Module Maths
          Sub Run()
              total = &HFFFFFFFF
          End Sub
      End Module
    SOLUTION
      Module Maths
          Sub Run()
              total = &B11111111111111111111111111111111
          End Sub
      End Module
    SAME
  end
end
