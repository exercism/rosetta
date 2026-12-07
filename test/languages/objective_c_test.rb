require "test_helper"

class ObjectiveCTest < RosettaTest
  track "objective-c"

  HEADER = "#import <Foundation/Foundation.h>\n\n@interface Leap : NSObject\n- (BOOL)isLeapYear:(NSInteger)year;\n@end\n".freeze
  SOURCE = "#import \"Leap.h\"\n\n@implementation Leap\n- (BOOL)isLeapYear:(NSInteger)year {\n  " \
           "return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);\n}\n@end\n".freeze

  def test_comments_and_imports_go
    assert_same_representation "@implementation A\n- (int)f { return 1; }\n@end\n",
      "#import \"A.h\"\n@import Foundation;\n// note\n@implementation A\n- (int)f { return 1; /* done */ }\n@end\n"
  end

  def test_classes_methods_and_parameters_are_renamed
    code = "@implementation %s\n- (BOOL)%s:(int)%s by:(int)%s { return %s %% %s == 0; }\n@end\n"
    assert_same_representation format(code, "Leap", "is", "a", "b", "a", "b"),
      format(code, "Year", "check", "x", "y", "x", "y")
  end

  def test_a_property_and_its_instance_variable_are_renamed_together
    code = "@interface A : NSObject\n@property int %s;\n@end\n@implementation A\n- (int)f { return _%s * 2; }\n@end\n"
    assert_same_representation format(code, "year", "year"), format(code, "value", "value")
    refute_same_representation format(code, "year", "year"), "@interface A : NSObject\n@property int year;\n@end\n" \
                                                            "@implementation A\n- (int)f { return year * 2; }\n@end\n"
  end

  def test_messages_to_the_library_keep_their_names
    refute_same_representation "@implementation A\n- (id)f:(NSString *)s { return [s uppercaseString]; }\n@end\n",
      "@implementation A\n- (id)f:(NSString *)s { return [s lowercaseString]; }\n@end\n"
  end

  def test_objective_c_strings_stay_apart_from_c_strings
    assert_same_representation 'id f(void) { return @"ab"; }', 'id f(void) { return @"a" @"b"; }'
    refute_same_representation 'id f(void) { return @"a"; }', 'id f(void) { return "a"; }'
  end

  def test_a_header_and_its_source_file_are_joined
    renamed = { "Leap.h" => HEADER.gsub("Leap", "Year").gsub("year", "y"),
                "Leap.m" => SOURCE.gsub("Leap", "Year").gsub("year", "y") }
    assert_equal Rosetta::RepresentSolution.("objective-c", { "Leap.h" => HEADER, "Leap.m" => SOURCE }).representation,
      Rosetta::RepresentSolution.("objective-c", renamed).representation
  end

  def test_the_test_file_is_ignored
    assert_equal Rosetta::RepresentSolution.("objective-c", { "Leap.h" => HEADER, "Leap.m" => SOURCE }).representation,
      Rosetta::RepresentSolution.("objective-c", { "Leap.h" => HEADER, "Leap.m" => SOURCE,
                                                   "LeapTest.m" => "@implementation LeapTest\n@end\n" }).representation
  end

  def test_the_names_of_an_ns_enum_are_renamed
    code = "typedef NS_ENUM(NSInteger, %s) { %s, %s };\n@interface A : NSObject\n- (%s)f;\n@end\n"
    assert_same_representation format(code, "Kind", "KindA", "KindB", "Kind"), format(code, "Sort", "SortX", "SortY", "Sort")
    refute_same_representation format(code, "Kind", "KindA", "KindB", "Kind"),
      format(code, "Kind", "KindA", "KindB", "Kind").sub("NS_ENUM", "NS_OPTIONS")
  end

  def test_nonnull_regions_parse
    assert_same_representation "NS_ASSUME_NONNULL_BEGIN\n@interface A : NSObject\n- (id)f;\n@end\nNS_ASSUME_NONNULL_END\n",
      "NS_ASSUME_NONNULL_BEGIN\n@interface B : NSObject\n- (id)g;\n@end\nNS_ASSUME_NONNULL_END\n"
  end

  # A message needs a selector.
  def test_syntax_errors_get_a_basic_representation_with_the_objective_c_version
    assert_basic_representation "void f(void) { [a getObjects:b range:[NSMakeRange(0, 1)]]; }"
  end
end
