require "test_helper"

class CppRepresentationLiteralsTest < RosettaTest
  track "cpp"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 0b11;
    SOLUTION
      int total = 3;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 1'000;
    SOLUTION
      int total = 1000;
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

  def test_ignores_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const char* path = R"(a\nb)";
    SOLUTION
      const char* path = "a\\nb";
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      const char* letters = "a\x41\101";
    SOLUTION
      const char* letters = "aAA";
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
      const char* greeting = "Hello, " "world";
    SOLUTION
      const char* greeting = "Hello, world";
    SAME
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

  def test_keeps_large_hexadecimal_numbers_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto limit = 0xFFFFFFFF;
    SOLUTION
      auto limit = 4294967295;
    DIFFERENT
  end

  def test_keeps_large_numbers_as_written
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      long limit = 10'000'000'000;
    SOLUTION
      long limit = 10000000000;
    DIFFERENT
  end

  def test_keeps_number_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      auto count = 10u;
    SOLUTION
      auto count = 10;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int count = 1;
    SOLUTION
      int count = 2;
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const char* greeting = "Hello";
    SOLUTION
      const char* greeting = "Goodbye";
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      const char* letters = "a\qb";
    SOLUTION
      const char* letters = "aqb";
    DIFFERENT
  end

  def test_keeps_wide_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const wchar_t* greeting = L"Hello";
    SOLUTION
      const wchar_t* greeting = "Hello";
    DIFFERENT
  end
end
