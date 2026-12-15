require "test_helper"

class EuphoriaRepresentationLiteralsTest < RosettaTest
  track "euphoria"

  def test_ignores_a_missing_zero_before_the_point
    assert_same_representation <<~SOLUTION, <<~SAME
      atom half = .50
    SOLUTION
      atom half = 0.5
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = 0b11
    SOLUTION
      integer limit = 3
    SAME
  end

  def test_ignores_decimal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = 0d9
    SOLUTION
      integer limit = 9
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = 1_000
    SOLUTION
      integer limit = 1000
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~SAME
      sequence word = "a\"b"
    SOLUTION
      sequence word = `a"b`
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      atom rate = 1e3
    SOLUTION
      atom rate = 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers_with_a_letter
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = 0x1F
    SOLUTION
      integer limit = 31
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = #1F
    SOLUTION
      integer limit = 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      integer limit = 0t17
    SOLUTION
      integer limit = 15
    SAME
  end

  def test_ignores_raw_string_quotes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      sequence pattern = `a\d`
    SOLUTION
      sequence pattern = "a\\d"
    SAME
  end

  def test_ignores_tab_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      sequence word = "a\tb"
    SOLUTION
      sequence word = "a	b"
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      atom rate = 1.50
    SOLUTION
      atom rate = 1.5
    SAME
  end

  def test_ignores_triple_quotes
    assert_same_representation <<~SOLUTION, <<~SAME
      sequence word = """ab"""
    SOLUTION
      sequence word = "ab"
    SAME
  end

  def test_keeps_characters_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer letter = 'a'
    SOLUTION
      integer letter = 97
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer letter = 'a'
    SOLUTION
      sequence letter = "a"
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sequence line = "-- hello"
    SOLUTION
      sequence line = "-- goodbye"
    DIFFERENT
  end

  def test_keeps_escaped_characters_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      integer letter = '\n'
    SOLUTION
      integer letter = 'n'
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      atom limit = 1
    SOLUTION
      atom limit = 1.0
    DIFFERENT
  end

  def test_keeps_hexadecimal_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      sequence word = "a\x41"
    SOLUTION
      sequence word = "aA"
    DIFFERENT
  end

  def test_keeps_multi_line_raw_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      sequence text = `a
      b`
    SOLUTION
      sequence text = "a\nb"
    DIFFERENT
  end
end
