require "test_helper"

class CrystalSnippetRulesTest < RosettaTest
  track "crystal"

  def test_collapses_blank_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def add(left, right)
        left + right
      end



      def subtract(left, right)
        left - right
      end
    SOLUTION
      def add(left, right)
        left + right
      end

      def subtract(left, right)
        left - right
      end
    SNIPPET
  end

  def test_keeps_comment_markers_in_strings
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      def label(count)
        "Item # #{count}" # The label
      end
    SOLUTION
      def label(count)
        "Item # #{count}"
      end
    SNIPPET
  end

  def test_keeps_requires_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def total(items)
        items.sum
      end

      require "json"
    SOLUTION
      def total(items)
        items.sum
      end

      require "json"
    SNIPPET
  end

  def test_keeps_requires_inside_a_module
    assert_snippet <<~SOLUTION, <<~SNIPPET
      module Shop
        require "json"

        def self.total(items)
          items.sum
        end
      end
    SOLUTION
      module Shop
        require "json"

        def self.total(items)
          items.sum
        end
      end
    SNIPPET
  end

  def test_removes_comments_after_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      def add(left, right)
        left + right # The answer
      end
    SOLUTION
      def add(left, right)
        left + right
      end
    SNIPPET
  end

  def test_removes_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Adds two numbers
      def add(left, right)
        # The answer
        left + right
      end
    SOLUTION
      def add(left, right)
        left + right
      end
    SNIPPET
  end

  def test_removes_lines_left_empty_by_a_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      count = 1
        # The next count
      total = 2
    SOLUTION
      count = 1
      total = 2
    SNIPPET
  end

  def test_skips_requires_after_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Big numbers
      require "big"
      # Json
      require "json"

      def total(items)
        items.sum
      end
    SOLUTION
      def total(items)
        items.sum
      end
    SNIPPET
  end

  def test_skips_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require "big"
      require "json"

      def total(items)
        items.sum
      end
    SOLUTION
      def total(items)
        items.sum
      end
    SNIPPET
  end

  def test_trims_blank_lines_at_start_and_end
    assert_snippet <<~SOLUTION, <<~SNIPPET


      count = 1


    SOLUTION
      count = 1
    SNIPPET
  end

  def test_lasagna_with_comments_and_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Lasagna in Crystal
      require "big"
      require "json"

      # Cooks lasagna
      class Lasagna
        EXPECTED_MINUTES = 40 # in the oven



        def remaining_minutes(actual : Int32)
          # How long is left
          EXPECTED_MINUTES - actual
        end

        def preparation_minutes(layers : Int32) # per layer
          layers * 2
        end
      end
    SOLUTION
      class Lasagna
        EXPECTED_MINUTES = 40

        def remaining_minutes(actual : Int32)
          EXPECTED_MINUTES - actual
        end

        def preparation_minutes(layers : Int32)
          layers * 2
        end
      end
    SNIPPET
  end

  def test_two_fer_with_comments_and_a_require
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      # Greets people
      require "string_scanner"

      # Says hello
      def two_fer(name = "you") # the default
        "One for #{name}, one for me." # not a #comment
      end
    SOLUTION
      def two_fer(name = "you")
        "One for #{name}, one for me."
      end
    SNIPPET
  end

  def test_leap_with_a_require_in_a_module_and_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Leap years
      module Year
        require "time"

        # Checks the year
        def self.leap?(year : Int32) : Bool
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0) # the rule
        end
      end

      require "json"
    SOLUTION
      module Year
        require "time"

        def self.leap?(year : Int32) : Bool
          year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)
        end
      end

      require "json"
    SNIPPET
  end
end
