require "test_helper"

class ObjectiveCRepresentationDeclarationsTest < RosettaTest
  track "objective-c"

  def test_keeps_autorelease_pools
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      void run(void) { @autoreleasepool { greet(); } }
    SOLUTION
      void run(void) { { greet(); } }
    DIFFERENT
  end

  def test_keeps_categories_apart_from_subclasses
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @interface Greeter (Loud)
      @end
    SOLUTION
      @interface Greeter : Loud
      @end
    DIFFERENT
  end

  def test_keeps_class_extensions_apart_from_classes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @interface Greeter ()
      @end
    SOLUTION
      @interface Greeter
      @end
    DIFFERENT
  end

  def test_keeps_class_methods_apart_from_instance_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SOLUTION
      @implementation Greeter
      + (int)count { return 1; }
      @end
    DIFFERENT
  end

  def test_keeps_nonnull_regions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      NS_ASSUME_NONNULL_BEGIN
      @interface Greeter : NSObject
      @end
      NS_ASSUME_NONNULL_END
    SOLUTION
      @interface Greeter : NSObject
      @end
    DIFFERENT
  end

  def test_keeps_ns_enum_apart_from_ns_options
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      typedef NS_ENUM(NSInteger, Kind) { KindSmall, KindLarge };
    SOLUTION
      typedef NS_OPTIONS(NSInteger, Kind) { KindSmall, KindLarge };
    DIFFERENT
  end

  def test_keeps_synthesize_apart_from_dynamic
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @implementation Greeter
      @synthesize name;
      @end
    SOLUTION
      @implementation Greeter
      @dynamic name;
      @end
    DIFFERENT
  end
end
