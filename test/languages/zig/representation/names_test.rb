require "test_helper"

class ZigRepresentationNamesTest < RosettaTest
  track "zig"

  def test_renames_constants_and_variables
    assert_names(
      <<~SOLUTION,
        const limit = 5;

        pub fn total() u32 {
            var sum: u32 = 0;
            sum += limit;
            return sum;
        }
      SOLUTION
      placeholders: %w[limit total sum],
      unchanged: %w[u32]
    )
  end

  def test_renames_destructured_variables
    assert_names(
      <<~SOLUTION,
        pub fn total(number: u32) u32 {
            const first, var second = .{ number, 2 };
            second += first;
            return second;
        }
      SOLUTION
      placeholders: %w[total number first second],
      unchanged: %w[u32]
    )
  end

  def test_renames_enum_values
    assert_names(
      <<~SOLUTION,
        const Colour = enum { red, blue };
        const paint = Colour.red;
      SOLUTION
      placeholders: %w[Colour red blue paint],
      unchanged: %w[enum]
    )
  end

  def test_renames_error_names
    assert_names(
      <<~SOLUTION,
        const ParseError = error{Overflow};

        pub fn parse() ParseError!u32 {
            return error.Overflow;
        }
      SOLUTION
      placeholders: %w[ParseError Overflow parse],
      unchanged: %w[u32]
    )
  end

  def test_renames_functions_and_parameters
    assert_names(
      <<~SOLUTION,
        pub fn add(left: u32, right: u32) u32 {
            return left + right;
        }
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[u32]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        pub fn run() void {
            outer: while (true) {
                break :outer;
            }
        }
      SOLUTION
      placeholders: %w[run outer],
      unchanged: %w[void]
    )
  end

  def test_renames_loop_captures
    assert_names(
      <<~SOLUTION,
        pub fn sum(items: []const u32) u32 {
            var total: u32 = 0;
            for (items, 0..) |item, index| {
                total += item + index;
            }
            return total;
        }
      SOLUTION
      placeholders: %w[sum items total item index],
      unchanged: %w[u32]
    )
  end

  def test_renames_payload_names
    assert_names(
      <<~SOLUTION,
        pub fn read(input: ?u32) u32 {
            const parsed = parse() catch |err| return err;
            if (input) |value| {
                return value + parsed;
            }
            return 0;
        }
      SOLUTION
      placeholders: %w[read input parsed err value],
      unchanged: %w[parse u32]
    )
  end

  def test_renames_struct_fields
    assert_names(
      <<~SOLUTION,
        const Point = struct { value: i32 };

        pub fn read(point: Point) i32 {
            return point.value;
        }
      SOLUTION
      placeholders: %w[Point value read point],
      unchanged: %w[i32]
    )
  end

  def test_renames_struct_methods
    assert_names(
      <<~SOLUTION,
        const Counter = struct {
            fn length() u32 {
                return 1;
            }
        };
      SOLUTION
      placeholders: %w[Counter length],
      unchanged: %w[u32]
    )
  end

  def test_keeps_built_in_functions
    assert_names(
      <<~SOLUTION,
        pub fn size(number: i32) u32 {
            return @abs(number);
        }
      SOLUTION
      placeholders: %w[size number],
      unchanged: %w[@abs]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        const std = @import("std");

        pub fn same(left: []const u8, right: []const u8) bool {
            return std.mem.eql(u8, left, right);
        }
      SOLUTION
      placeholders: %w[same left right],
      unchanged: %w[std mem eql]
    )
  end

  def test_keeps_uses_of_imports
    assert_names(
      <<~SOLUTION,
        const std = @import("std");

        pub fn run() void {
            std.debug.print("a", .{});
        }
      SOLUTION
      placeholders: %w[run],
      unchanged: %w[std debug print]
    )
  end

  def test_keeps_the_discard
    assert_names(
      <<~SOLUTION,
        pub fn count(items: []const u32) void {
            for (items) |_| {}
        }
      SOLUTION
      placeholders: %w[count items],
      unchanged: %w[_]
    )
  end
end
