require "test_helper"

class WrenRepresentationLiteralsTest < RosettaTest
  track "wren"

  def test_ignores_decimal_points_on_whole_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1.0
    SOLUTION
      var limit = 1
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 1e3
    SOLUTION
      var limit = 1000
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      var limit = 0x1F
    SOLUTION
      var limit = 31
    SAME
  end

  def test_ignores_newline_escapes_before_interpolation
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "one\n%(name)"
    SOLUTION
      var text = "one
      %(name)"
    SAME
  end

  def test_ignores_newline_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "one\ntwo"
    SOLUTION
      var text = "one
      two"
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      var text = """hello"""
    SOLUTION
      var text = "hello"
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      var ratio = 1.50
    SOLUTION
      var ratio = 1.5
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      var text = "\u0041"
    SOLUTION
      var text = "A"
    SAME
  end

  def test_keeps_byte_escapes_apart
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      var text = "\x41"
    SOLUTION
      var text = "x41"
    DIFFERENT
  end

  def test_keeps_empty_strings_apart_from_spaces
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = ""
    SOLUTION
      var text = " "
    DIFFERENT
  end

  def test_keeps_interpolations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = "%(first)"
    SOLUTION
      var text = "%(second)"
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var ratio = 1.5
    SOLUTION
      var ratio = 1.25
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = "hello"
    SOLUTION
      var text = "goodbye"
    DIFFERENT
  end

  def test_keeps_text_around_interpolations_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      var text = "one%(name)"
    SOLUTION
      var text = "%(name)one"
    DIFFERENT
  end
end
