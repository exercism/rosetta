require "test_helper"

class RustRepresentationLiteralsTest < RosettaTest
  track "rust"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u64 = 0b11;
    SOLUTION
      const VALUE: u64 = 3;
    SAME
  end

  def test_ignores_digit_separators_before_a_float_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      const RATE: f64 = 2.0_f64;
    SOLUTION
      const RATE: f64 = 2.0f64;
    SAME
  end

  def test_ignores_digit_separators_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u32 = 1_000_u32;
    SOLUTION
      const VALUE: u32 = 1000u32;
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u64 = 1_000;
    SOLUTION
      const VALUE: u64 = 1000;
    SAME
  end

  def test_ignores_escaped_quotes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const TEXT: &str = "\'\"";
    SOLUTION
      const TEXT: &str = "'\"";
    SAME
  end

  def test_ignores_escapes_in_raw_strings
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const TEXT: &str = r"a\n";
    SOLUTION
      const TEXT: &str = "a\\n";
    SAME
  end

  def test_ignores_escapes_of_line_breaks
    assert_same_representation <<~'SOLUTION', <<~SAME
      const TEXT: &str = "one\ntwo";
    SOLUTION
      const TEXT: &str = "one
      two";
    SAME
  end

  def test_ignores_escapes_of_ordinary_characters
    assert_same_representation <<~'SOLUTION', <<~SAME
      const TEXT: &str = "\x41\u{41}\u{0041}";
    SOLUTION
      const TEXT: &str = "AAA";
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      const RATE: f64 = 1e3;
    SOLUTION
      const RATE: f64 = 1000.0;
    SAME
  end

  def test_ignores_hashes_around_raw_strings
    assert_same_representation <<~SOLUTION, <<~'SAME'
      const TEXT: &str = r#"say "hi""#;
    SOLUTION
      const TEXT: &str = "say \"hi\"";
    SAME
  end

  def test_ignores_hexadecimal_numbers_before_a_suffix
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u8 = 0x1Fu8;
    SOLUTION
      const VALUE: u8 = 31u8;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u64 = 0x1F;
    SOLUTION
      const VALUE: u64 = 31;
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const VALUE: u64 = 0o17;
    SOLUTION
      const VALUE: u64 = 15;
    SAME
  end

  def test_ignores_raw_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      const TEXT: &str = r"hello";
    SOLUTION
      const TEXT: &str = "hello";
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      const RATE: f64 = 1.50;
    SOLUTION
      const RATE: f64 = 1.5;
    SAME
  end

  def test_keeps_byte_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const TEXT: &[u8] = b"a";
    SOLUTION
      const TEXT: &[u8] = "a";
    DIFFERENT
  end

  def test_keeps_c_strings_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const TEXT: &CStr = c"a";
    SOLUTION
      const TEXT: &CStr = "a";
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const TEXT: &str = ";";
    SOLUTION
      const TEXT: &str = ":";
    DIFFERENT
  end

  def test_keeps_escaped_carriage_returns_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      fn show() -> &'static str {
          "one\r\ntwo"
      }
    SOLUTION
      fn show() -> &'static str {
          "one\ntwo"
      }
    DIFFERENT
  end

  def test_keeps_escapes_beyond_unicode_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const TEXT: &str = "\u{110000}";
    SOLUTION
      const TEXT: &str = "\u{110001}";
    DIFFERENT
  end

  def test_keeps_escapes_of_invalid_bytes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const TEXT: &[u8] = b"\xff";
    SOLUTION
      const TEXT: &[u8] = b"\xfe";
    DIFFERENT
  end

  def test_keeps_escapes_of_surrogates_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const TEXT: &str = "\u{D800}";
    SOLUTION
      const TEXT: &str = "\u{D801}";
    DIFFERENT
  end

  def test_keeps_float_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const RATE: f64 = 1.0f32;
    SOLUTION
      const RATE: f64 = 1.0;
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const VALUE: u64 = 1.0;
    SOLUTION
      const VALUE: u64 = 1;
    DIFFERENT
  end

  def test_keeps_integer_suffixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const VALUE: u64 = 1u8;
    SOLUTION
      const VALUE: u64 = 1;
    DIFFERENT
  end

  def test_keeps_raw_strings_with_backslashes_apart
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const TEXT: &str = r"\n";
    SOLUTION
      const TEXT: &str = "\n";
    DIFFERENT
  end
end
