require "test_helper"

class ObjectiveCRepresentationNamesTest < RosettaTest
  track "objective-c"

  def test_renames_c_functions_and_variables
    assert_names(
      <<~SOLUTION,
        int area(int width) {
            int result = width * width;
            return result;
        }
      SOLUTION
      placeholders: %w[area width result],
      unchanged: %w[int]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        void run(NSArray *items) {
            for (id item in items) { }
            for (NSString *name in items) { }
        }
      SOLUTION
      placeholders: %w[run items item name],
      unchanged: %w[NSArray NSString]
    )
  end

  def test_renames_blocks_and_parameters
    assert_names(
      <<~SOLUTION,
        void run(void) {
            int (^add)(int, int) = ^int(int left, int right) { return left + right; };
        }
      SOLUTION
      placeholders: %w[run add left right],
      unchanged: %w[int]
    )
  end

  def test_renames_classes_methods_and_parameters
    assert_names(
      <<~SOLUTION,
        @implementation Leap
        - (BOOL)is:(int)year divisibleBy:(int)divisor { return year % divisor == 0; }
        @end
      SOLUTION
      placeholders: %w[Leap is year divisibleBy divisor],
      unchanged: %w[BOOL int]
    )
  end

  def test_renames_class_methods
    assert_names(
      <<~SOLUTION,
        @implementation Maths
        + (int)twice:(int)value { return value * 2; }
        @end
      SOLUTION
      placeholders: %w[Maths twice value],
      unchanged: %w[int]
    )
  end

  def test_renames_properties_and_instance_variables
    assert_names(
      <<~SOLUTION,
        @interface Counter : NSObject
        @property int count;
        @end
        @implementation Counter
        - (int)double { return _count * 2; }
        @end
      SOLUTION
      placeholders: %w[Counter count double],
      unchanged: %w[NSObject int]
    )
  end

  def test_renames_declared_instance_variables
    assert_names(
      <<~SOLUTION,
        @interface Counter : NSObject {
            int _count;
        }
        @end
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[NSObject int]
    )
  end

  def test_renames_synthesized_names
    assert_names(
      <<~SOLUTION,
        @implementation Counter
        @synthesize name = _name;
        @end
      SOLUTION
      placeholders: %w[Counter name],
      unchanged: []
    )
  end

  def test_renames_protocols
    assert_names(
      <<~SOLUTION,
        @protocol Shape <NSObject>
        - (int)area;
        @end
        @interface Square : NSObject <Shape>
        @end
      SOLUTION
      placeholders: %w[Shape area Square],
      unchanged: %w[NSObject int]
    )
  end

  def test_renames_categories_but_keeps_the_class
    assert_names(
      <<~SOLUTION,
        @interface NSString (Shouting)
        - (NSString *)shout;
        @end
      SOLUTION
      placeholders: %w[Shouting shout],
      unchanged: %w[NSString]
    )
  end

  def test_renames_enums_made_with_ns_enum
    assert_names(
      <<~SOLUTION,
        typedef NS_ENUM(NSInteger, Kind) { KindSmall, KindLarge };
      SOLUTION
      placeholders: %w[Kind KindSmall KindLarge],
      unchanged: %w[NSInteger]
    )
  end

  def test_renames_library_names_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        @implementation Greeter
        - (int)count { return 1; }
        @end
      SOLUTION
      placeholders: %w[Greeter count],
      unchanged: %w[int]
    )
  end

  def test_keeps_library_classes
    assert_names(
      <<~SOLUTION,
        @interface Greeter : NSObject
        @end
      SOLUTION
      placeholders: %w[Greeter],
      unchanged: %w[NSObject]
    )
  end

  def test_keeps_library_messages
    assert_names(
      <<~SOLUTION,
        id shout(NSString *text) { return [text uppercaseString]; }
      SOLUTION
      placeholders: %w[shout text],
      unchanged: %w[NSString uppercaseString]
    )
  end

  def test_keeps_selector_names
    assert_names(
      <<~SOLUTION,
        SEL action = @selector(greet:);
      SOLUTION
      placeholders: %w[action],
      unchanged: %w[greet]
    )
  end

  def test_keeps_properties_apart_from_instance_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @interface Counter : NSObject
      @property int count;
      @end
      @implementation Counter
      - (int)double { return _count * 2; }
      @end
    SOLUTION
      @interface Counter : NSObject
      @property int count;
      @end
      @implementation Counter
      - (int)double { return count * 2; }
      @end
    DIFFERENT
  end
end
