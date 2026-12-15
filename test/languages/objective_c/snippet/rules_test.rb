require "test_helper"

class ObjectiveCSnippetRulesTest < RosettaTest
  track "objective-c"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @implementation Greeter



      - (int)count { return 1; }
      @end
    SOLUTION
      @implementation Greeter

      - (int)count { return 1; }
      @end
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      NSString *link = @"# home // http://exercism.org /* top */";
    SOLUTION
      NSString *link = @"# home // http://exercism.org /* top */";
    SNIPPET
  end

  def test_keeps_imports_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @implementation Greeter
      @end
      #import "Helper.h"
    SOLUTION
      @implementation Greeter
      @end
      #import "Helper.h"
    SNIPPET
  end

  def test_keeps_include_guards
    solution = { "solution.h" => <<~SOLUTION }
      #ifndef GREETER_H
      #define GREETER_H

      @interface Greeter : NSObject
      @end

      #endif
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      #ifndef GREETER_H
      #define GREETER_H

      @interface Greeter : NSObject
      @end

      #endif
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      /* Greets someone */
      @implementation Greeter
      /*
       * The greeting
       */
      - (NSString *)greet:(NSString *)name { return name; }
      @end
    SOLUTION
      @implementation Greeter
      - (NSString *)greet:(NSString *)name { return name; }
      @end
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @implementation Greeter
      - (NSString *)greet:(NSString *)name { return name; }  // The greeting
      @end
    SOLUTION
      @implementation Greeter
      - (NSString *)greet:(NSString *)name { return name; }
      @end
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Greets someone
      @implementation Greeter
      // The greeting
      - (NSString *)greet:(NSString *)name { return name; }
      @end
    SOLUTION
      @implementation Greeter
      - (NSString *)greet:(NSString *)name { return name; }
      @end
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #import <Foundation/Foundation.h>
      #import "Greeter.h"

      @implementation Greeter
      @end
    SOLUTION
      @implementation Greeter
      @end
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #include <stdbool.h>

      @implementation Greeter
      @end
    SOLUTION
      @implementation Greeter
      @end
    SNIPPET
  end

  def test_skips_module_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @import Foundation;

      @implementation Greeter
      @end
    SOLUTION
      @implementation Greeter
      @end
    SNIPPET
  end

  def test_skips_pragmas
    solution = { "solution.h" => <<~SOLUTION }
      #pragma once

      @interface Greeter : NSObject
      @end
    SOLUTION
    assert_snippet solution, <<~SNIPPET
      @interface Greeter : NSObject
      @end
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      @implementation Greeter
      @end


    SOLUTION
      @implementation Greeter
      @end
    SNIPPET
  end

  def test_combines_leap_year_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      // Leap years follow the Gregorian calendar.
      #import <Foundation/Foundation.h>
      #import "Leap.h"

      /* A year checker. */
      @implementation Leap

      // Every fourth year, except centuries not divisible by 400
      - (BOOL)isLeapYear:(NSInteger)year {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0); // done
      }


      @end
    SOLUTION
      @implementation Leap

      - (BOOL)isLeapYear:(NSInteger)year {
          return year % 4 == 0 && (year % 100 != 0 || year % 400 == 0);
      }

      @end
    SNIPPET
  end

  def test_combines_class_method_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      @import Foundation;
      #include <math.h>

      // Doubles a number.
      @interface Maths : NSObject
      /* The doubled value. */
      + (NSInteger)twice:(NSInteger)value;
      @end

      @implementation Maths
      + (NSInteger)twice:(NSInteger)value {
          return value * 2;
      }
      @end
    SOLUTION
      @interface Maths : NSObject
      + (NSInteger)twice:(NSInteger)value;
      @end

      @implementation Maths
      + (NSInteger)twice:(NSInteger)value {
          return value * 2;
      }
      @end
    SNIPPET
  end

  def test_combines_header_solution
    assert_snippet <<~SOLUTION, <<~SNIPPET
      #ifndef GREETER_H
      #define GREETER_H

      #import <Foundation/Foundation.h>

      // Says hello.
      @interface Greeter : NSObject

      /* Builds the greeting. */
      - (NSString *)greet:(NSString *)name;

      @end

      #endif // GREETER_H
    SOLUTION
      #ifndef GREETER_H
      #define GREETER_H

      #import <Foundation/Foundation.h>

      @interface Greeter : NSObject

      - (NSString *)greet:(NSString *)name;

      @end

      #endif
    SNIPPET
  end
end
