require "test_helper"

class JqSnippetRulesTest < RosettaTest
  track "jq"

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~SOLUTION, <<~SNIPPET
      "Item #1"
    SOLUTION
      "Item #1"
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      .year % 4 == 0 # Divides by 4
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_removes_comments_inside_functions
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def leap:
        # Divides by 4
        . % 4 == 0;
    SOLUTION
      def leap:
        . % 4 == 0;
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # A leap year divides by 4
      .year % 4 == 0
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_skips_imports
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "lib" as lib;

      .year % 4 == 0
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_skips_includes
    assert_snippet <<~SOLUTION, <<~SNIPPET
      include "util";

      .year % 4 == 0
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_skips_module_header
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module {name: "leap"};

      .year % 4 == 0
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_skips_several_directives
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module {name: "leap"};
      import "lib" as lib;
      include "util";

      .year % 4 == 0
    SOLUTION
      .year % 4 == 0
    SNIPPET
  end

  def test_skips_directives_and_removes_comments_in_a_leap_check
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module {name: "leap"};
      import "lib" as lib;
      include "util";

      # A leap year divides by 4.
      def leap:
        # Not by 100, unless by 400
        . % 4 == 0 and (. % 100 != 0 or . % 400 == 0);

      .year | leap # Is it?
    SOLUTION
      def leap:
        . % 4 == 0 and (. % 100 != 0 or . % 400 == 0);

      .year | leap
    SNIPPET
  end

  def test_keeps_comment_markers_in_a_greeting
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      # Builds a greeting.
      include "util";

      def greet($name):
        # The "#" marks the number
        "Item #1: \($name)"; # The text

      .name | greet(.)
    SOLUTION
      def greet($name):
        "Item #1: \($name)";

      .name | greet(.)
    SNIPPET
  end

  def test_removes_a_comment_inside_a_reduce
    assert_snippet <<~SOLUTION, <<~SNIPPET
      import "lib" as lib;

      # Sums the items.
      reduce .[] as $item (0; # Start at zero
        . + $item)
    SOLUTION
      reduce .[] as $item (0;
        . + $item)
    SNIPPET
  end
end
