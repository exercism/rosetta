require "test_helper"

class ObjectiveCRepresentationFilesTest < RosettaTest
  track "objective-c"

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      #import <Foundation/Foundation.h>
      #import "Greeter.h"
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SOLUTION
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SAME
  end

  def test_drops_module_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      @import Foundation;
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SOLUTION
      @implementation Greeter
      - (int)count { return 1; }
      @end
    SAME
  end

  def test_ignores_test_files
    solution = { "Leap.m" => <<~LEAP }
      @implementation Leap
      - (BOOL)isLeapYear:(NSInteger)year { return year % 4 == 0; }
      @end
    LEAP
    same = { "Leap.m" => <<~LEAP, "LeapTest.m" => <<~LEAPTEST }
      @implementation Leap
      - (BOOL)isLeapYear:(NSInteger)year { return year % 4 == 0; }
      @end
    LEAP
      @implementation LeapTest
      @end
    LEAPTEST
    assert_same_representation solution, same
  end

  def test_joins_header_and_source
    solution = { "Leap.h" => <<~LEAP, "Leap.m" => <<~LEAP_2 }
      #import <Foundation/Foundation.h>

      @interface Leap : NSObject
      - (BOOL)isLeapYear:(NSInteger)year;
      @end
    LEAP
      #import "Leap.h"

      @implementation Leap
      - (BOOL)isLeapYear:(NSInteger)year { return year % 4 == 0; }
      @end
    LEAP_2
    same = { "Leap.h" => <<~LEAP, "Leap.m" => <<~LEAP_2 }
      #import <Foundation/Foundation.h>

      @interface Year : NSObject
      - (BOOL)check:(NSInteger)number;
      @end
    LEAP
      #import "Leap.h"

      @implementation Year
      - (BOOL)check:(NSInteger)number { return number % 4 == 0; }
      @end
    LEAP_2
    assert_same_representation solution, same
  end
end
