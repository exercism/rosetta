require "test_helper"

class ObjectiveCRepresentationLiteralsTest < RosettaTest
  track "objective-c"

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
      int total = 1e3;
    SOLUTION
      int total = 1000.0;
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
      NSString *letters = @"a\x41\n";
    SOLUTION
      NSString *letters = @"aA\012";
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      int total = 1.50;
    SOLUTION
      int total = 1.5;
    SAME
  end

  def test_joins_a_c_string_to_an_objective_c_string
    assert_same_representation <<~SOLUTION, <<~SAME
      NSString *greeting = @"Hello, " "world";
    SOLUTION
      NSString *greeting = @"Hello, world";
    SAME
  end

  def test_joins_neighbouring_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      NSString *greeting = @"Hello, " @"world";
    SOLUTION
      NSString *greeting = @"Hello, world";
    SAME
  end

  def test_keeps_boxed_numbers_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      id count = @1;
    SOLUTION
      id count = 1;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      int count = 1;
    SOLUTION
      int count = 2;
    DIFFERENT
  end

  def test_keeps_objective_c_strings_apart_from_c_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      id greeting = @"Hello";
    SOLUTION
      id greeting = "Hello";
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      NSString *greeting = @"Hello";
    SOLUTION
      NSString *greeting = @"Goodbye";
    DIFFERENT
  end
end
