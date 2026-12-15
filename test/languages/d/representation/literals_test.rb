require "test_helper"

class DRepresentationLiteralsTest < RosettaTest
  track "d"

  def test_ignores_backtick_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      string path = `a\b`;
    SOLUTION
      string path = "a\\b";
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0b11;
    SOLUTION
      int total = 3;
    SAME
  end

  def test_ignores_brackets_around_a_string_template_argument
    assert_same_representation <<~SOLUTION, <<~SAME
      auto doubled = items.map!"a * 2";
    SOLUTION
      auto doubled = items.map!("a * 2");
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 1_000;
    SOLUTION
      int total = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      double rate = 1.5e3;
    SOLUTION
      double rate = 1500.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0x1F;
    SOLUTION
      int total = 31;
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      string path = r"a\b";
    SOLUTION
      string path = "a\\b";
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      string letters = "A\x41";
    SOLUTION
      string letters = "AA";
    SAME
  end

  def test_ignores_token_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      string code = q{a < b};
    SOLUTION
      string code = "a < b";
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      double rate = 1.50;
    SOLUTION
      double rate = 1.5;
    SAME
  end

  def test_keeps_byte_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      string letter = "\xE9";
    SOLUTION
      string letter = "é";
    DIFFERENT
  end

  def test_keeps_const_characters_apart_from_const_lists
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const(char)[] letters;
    SOLUTION
      const char[] letters;
    DIFFERENT
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto rate = 1.0f;
    SOLUTION
      auto rate = 1.0;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto rate = 1.0;
    SOLUTION
      auto rate = 1;
    DIFFERENT
  end

  def test_keeps_hex_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto bytes = x"0A";
    SOLUTION
      auto bytes = x"0B";
    DIFFERENT
  end

  def test_keeps_interpolated_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto greeting = i"Hello $(name)";
    SOLUTION
      auto greeting = i"Goodbye $(name)";
    DIFFERENT
  end

  def test_keeps_large_hexadecimal_numbers_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto limit = 0xFFFFFFFF;
    SOLUTION
      auto limit = 4294967295;
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto count = 1L;
    SOLUTION
      auto count = 1;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int count = 1;
    SOLUTION
      int count = 2;
    DIFFERENT
  end

  def test_keeps_string_suffixes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto greeting = "Hello"d;
    SOLUTION
      auto greeting = "Hello";
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      string greeting = "Hello";
    SOLUTION
      string greeting = "Goodbye";
    DIFFERENT
  end
end
