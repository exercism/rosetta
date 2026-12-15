require "test_helper"

class CRepresentationLiteralsTest < RosettaTest
  track "c"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0b11;
    SOLUTION
      int total = 3;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      double rate = 1e3;
    SOLUTION
      double rate = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0x1F;
    SOLUTION
      int total = 31;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 017;
    SOLUTION
      int total = 15;
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const char *text = "a\x41\n";
    SOLUTION
      const char *text = "aA\012";
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      double rate = 1.50;
    SOLUTION
      double rate = 1.5;
    SAME
  end

  def test_joins_neighbouring_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      const char *text = "a" "b";
    SOLUTION
      const char *text = "ab";
    SAME
  end

  def test_keeps_large_hexadecimal_numbers_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      long limit = 0xFFFFFFFF;
    SOLUTION
      long limit = 4294967295;
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      unsigned limit = 10u;
    SOLUTION
      unsigned limit = 10;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int limit = 1000;
    SOLUTION
      int limit = 100;
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const char *text = "a";
    SOLUTION
      const char *text = "b";
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      const char *text = "a\qb";
    SOLUTION
      const char *text = "aqb";
    DIFFERENT
  end

  def test_keeps_wide_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const char *text = "a";
    SOLUTION
      const wchar_t *text = L"a";
    DIFFERENT
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 1'000;
    SOLUTION
      int total = 1000;
    SAME
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      float rate = 1.0f;
    SOLUTION
      float rate = 1.0;
    DIFFERENT
  end
end
