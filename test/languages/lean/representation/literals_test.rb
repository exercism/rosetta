require "test_helper"

class LeanRepresentationLiteralsTest < RosettaTest
  track "lean"

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def count : Nat := 0b11
    SOLUTION
      def count : Nat := 3
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      def count : Nat := 1_000
    SOLUTION
      def count : Nat := 1000
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      def price : Float := 1e3
    SOLUTION
      def price : Float := 1000.0
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def count : Nat := 0x1F
    SOLUTION
      def count : Nat := 31
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      def count : Nat := 0o17
    SOLUTION
      def count : Nat := 15
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      def text : String := "a\tb\n"
    SOLUTION
      def text : String := "a	b
      "
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      def price : Float := 1.50
    SOLUTION
      def price : Float := 1.5
    SAME
  end

  def test_keeps_characters_apart_from_strings_inside_tactics
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def letter : Char := by exact "a"
    SOLUTION
      def letter : Char := by exact 'a'
    DIFFERENT
  end

  def test_keeps_characters_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def letter : Char := 'a'
    SOLUTION
      def letter : Char := "a"
    DIFFERENT
  end

  def test_keeps_decimals_apart_from_naturals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def count := 1
    SOLUTION
      def count := 1.0
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text (name : String) : String := s!"hi {name}"
    SOLUTION
      def text (name : String) : String := s!"hi name"
    DIFFERENT
  end

  def test_keeps_interpolation_prefixes_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text (name : String) : String := s!"hi {name}"
    SOLUTION
      def text (name : String) : String := f!"hi {name}"
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def count : Nat := 1
    SOLUTION
      def count : Nat := 2
    DIFFERENT
  end

  def test_keeps_strings_apart_inside_tactics
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text : String := by exact "a"
    SOLUTION
      def text : String := by exact "b"
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def text : String := "hello"
    SOLUTION
      def text : String := "world"
    DIFFERENT
  end

  def test_keeps_unknown_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      def text : String := "\x41"
    SOLUTION
      def text : String := "A"
    DIFFERENT
  end
end
