require "test_helper"

class ZigRepresentationRulesTest < RosettaTest
  track "zig"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      fn run( void {
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      //! Maths helpers

      /// Adds two numbers
      pub fn add(left: i32, right: i32) i32 {
          // the sum
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SAME
  end

  def test_drops_imports_inside_functions
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn run() void {
          const math = @import("std").math;
          _ = math;
      }
    SOLUTION
      pub fn run() void {
          _ = math;
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      const std = @import("std");
      const math = @import("std").math;
      const print = @import("std").debug.print;

      pub fn run() void {}
    SOLUTION
      pub fn run() void {}
    SAME
  end

  def test_ignores_binary_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0b11;
    SOLUTION
      const limit = 3;
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn next(number: u32) u32 {
          return (number + 1);
      }
    SOLUTION
      pub fn next(number: u32) u32 {
          return number + 1;
      }
    SAME
  end

  def test_ignores_digit_separators
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 1_000;
    SOLUTION
      const limit = 1000;
    SAME
  end

  def test_ignores_exponents
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = 1e3;
    SOLUTION
      const rate = 1000.0;
    SAME
  end

  def test_ignores_hexadecimal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0x1F;
    SOLUTION
      const limit = 31;
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {

        return   left+right;

      }
    SAME
  end

  def test_ignores_octal_numbers
    assert_same_representation <<~SOLUTION, <<~SAME
      const limit = 0o17;
    SOLUTION
      const limit = 15;
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      const text = "a\nb";
    SOLUTION
      const text = "a\x0Ab";
    SAME
  end

  def test_ignores_trailing_commas
    assert_same_representation <<~SOLUTION, <<~SAME
      const numbers = [_]u8{ 1, 2, 3 };
    SOLUTION
      const numbers = [_]u8{
          1,
          2,
          3,
      };
    SAME
  end

  def test_ignores_trailing_zeros
    assert_same_representation <<~SOLUTION, <<~SAME
      const rate = 1.50;
    SOLUTION
      const rate = 1.5;
    SAME
  end

  def test_ignores_unicode_escapes
    assert_same_representation <<~SOLUTION, <<~'SAME'
      const text = "A";
    SOLUTION
      const text = "\u{41}";
    SAME
  end

  def test_keeps_bitwise_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn flag(number: u32) u32 {
          return number | 1;
      }
    SOLUTION
      pub fn flag(number: u32) u32 {
          return number & 1;
      }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn double(number: u32) u32 {
          return (number + 1) * 2;
      }
    SOLUTION
      pub fn double(number: u32) u32 {
          return number + 1 * 2;
      }
    DIFFERENT
  end

  def test_keeps_byte_escapes_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~'DIFFERENT'
      const text = "\xff";
    SOLUTION
      const text = "\\xff";
    DIFFERENT
  end

  def test_keeps_characters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const letter = 'a';
    SOLUTION
      const letter = 'b';
    DIFFERENT
  end

  def test_keeps_const_apart_from_var
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn run(number: u32) void {
          const copy = number;
          _ = copy;
      }
    SOLUTION
      pub fn run(number: u32) void {
          var copy = number;
          _ = copy;
      }
    DIFFERENT
  end

  def test_keeps_defer
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn run() void {
          defer cleanup();
      }
    SOLUTION
      pub fn run() void {
          cleanup();
      }
    DIFFERENT
  end

  def test_keeps_destructured_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn take(number: u32) u32 {
          const first, const second = .{ number, 2 };
          return first + second;
      }
    SOLUTION
      pub fn take(number: u32) u32 {
          const first, const second = .{ number, 2 };
          return second + first;
      }
    DIFFERENT
  end

  def test_keeps_enum_values_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const Colour = enum { red, blue };
      const paint = Colour.red;
    SOLUTION
      const Colour = enum { red, blue };
      const paint = Colour.blue;
    DIFFERENT
  end

  def test_keeps_exports
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      export fn run() void {}
    SOLUTION
      fn run() void {}
    DIFFERENT
  end

  def test_keeps_floats_apart_from_integers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const rate = 1.0;
    SOLUTION
      const rate = 1;
    DIFFERENT
  end

  def test_keeps_numbers_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const limit = 1000;
    SOLUTION
      const limit = 100;
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn next(number: u32) u32 {
          return number + 1;
      }
    SOLUTION
      pub fn next(number: u32) u32 {
          return number - 1;
      }
    DIFFERENT
  end

  def test_keeps_pub
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn run() void {}
    SOLUTION
      fn run() void {}
    DIFFERENT
  end

  def test_keeps_strings_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      const text = "a";
    SOLUTION
      const text = "b";
    DIFFERENT
  end

  def test_keeps_wrapping_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn next(number: u8) u8 {
          return number +% 1;
      }
    SOLUTION
      pub fn next(number: u8) u8 {
          return number +| 1;
      }
    DIFFERENT
  end
end
