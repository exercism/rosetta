require "test_helper"

class ZigSnippetRulesTest < RosettaTest
  track "zig"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const one = 1;



      const two = 2;
    SOLUTION
      const one = 1;

      const two = 2;
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const url = "https://exercism.org // home";
    SOLUTION
      const url = "https://exercism.org // home";
    SNIPPET
  end

  def test_keeps_other_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const std = @import("std");
      const math = @import("std").math;

      pub fn double(number: u32) u32 {
          return math.mul(u32, number, 2) catch 0;
      }
    SOLUTION
      const math = @import("std").math;

      pub fn double(number: u32) u32 {
          return math.mul(u32, number, 2) catch 0;
      }
    SNIPPET
  end

  def test_keeps_std_import_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const limit = 10;
      const std = @import("std");

      pub fn small(number: u32) bool {
          return std.math.order(number, limit) == .lt;
      }
    SOLUTION
      const limit = 10;
      const std = @import("std");

      pub fn small(number: u32) bool {
          return std.math.order(number, limit) == .lt;
      }
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      pub fn add(left: i32, right: i32) i32 {
          return left + right; // the sum
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Adds two numbers
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /// Adds two numbers
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SNIPPET
  end

  def test_removes_module_doc_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //! Maths helpers

      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SNIPPET
  end

  def test_skips_std_import
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const std = @import("std");

      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SOLUTION
      pub fn add(left: i32, right: i32) i32 {
          return left + right;
      }
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      const one = 1;


    SOLUTION
      const one = 1;
    SNIPPET
  end

  def test_removes_comments_docs_and_extra_blank_lines_in_a_leap_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET

      //! Leap year checks.

      const std = @import("std");

      /// Reports whether the year is a leap year.
      pub fn isLeapYear(year: u32) bool {
          // Every fourth year...
          if (year % 4 != 0) return false;



          // ...except centuries, unless divisible by 400.
          return year % 100 != 0 or year % 400 == 0; // done
      }

    SOLUTION
      pub fn isLeapYear(year: u32) bool {
          if (year % 4 != 0) return false;

          return year % 100 != 0 or year % 400 == 0;
      }
    SNIPPET
  end

  def test_keeps_the_other_import_and_comment_markers_in_a_greeting
    assert_snippet <<~SOLUTION, <<~SNIPPET
      const std = @import("std");
      const math = @import("std").math;

      /// A greeting for the person.
      const greeting = "Hello // not a comment";

      pub fn greet(name: []const u8, buffer: []u8) ![]u8 {
          return std.fmt.bufPrint(buffer, "{s}, {s}!", .{ greeting, name }); // build the text
      }

      test "greet" {
          var buffer: [64]u8 = undefined; // room for the text
          _ = try greet("Alice", &buffer);
      }
    SOLUTION
      const math = @import("std").math;

      const greeting = "Hello // not a comment";

      pub fn greet(name: []const u8, buffer: []u8) ![]u8 {
          return std.fmt.bufPrint(buffer, "{s}, {s}!", .{ greeting, name });
      }

      test "greet" {
          var buffer: [64]u8 = undefined;
          _ = try greet("Alice", &buffer);
      }
    SNIPPET
  end

  def test_removes_comments_and_blank_lines_in_a_struct
    assert_snippet <<~SOLUTION, <<~SNIPPET
      //! Counts the words in a sentence.

      const std = @import("std");

      // How many words there are.
      pub const Counter = struct {
          count: usize = 0,

          pub fn add(self: *Counter) void {
              self.count += 1; // one more
          }



          // Starts again.
          pub fn reset(self: *Counter) void {
              self.count = 0;
          }
      };
    SOLUTION
      pub const Counter = struct {
          count: usize = 0,

          pub fn add(self: *Counter) void {
              self.count += 1;
          }

          pub fn reset(self: *Counter) void {
              self.count = 0;
          }
      };
    SNIPPET
  end
end
