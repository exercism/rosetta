require "test_helper"

class RubySnippetRulesTest < RosettaTest
  track "ruby"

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

  def test_keeps_hashes_in_symbols_and_regexes
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      PATTERN = /#\d+/
      KEY = :"#id"
    SOLUTION
      PATTERN = /#\d+/
      KEY = :"#id"
    SNIPPET
  end

  def test_keeps_requires_below_code
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require "set"

      def unique(items) = items.to_set

      require "json"
    SOLUTION
      def unique(items) = items.to_set

      require "json"
    SNIPPET
  end

  def test_keeps_requires_inside_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      class Shop
        require "set"

        def items = Set.new
      end
    SOLUTION
      class Shop
        require "set"

        def items = Set.new
      end
    SNIPPET
  end

  def test_removes_block_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      =begin
      Adds two numbers
      =end
      def add(left, right)
        left + right
      end
    SOLUTION
      def add(left, right)
        left + right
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

  def test_removes_magic_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # frozen_string_literal: true

      def add(left, right)
        left + right
      end
    SOLUTION
      def add(left, right)
        left + right
      end
    SNIPPET
  end

  def test_skips_require_after_block_comment
    assert_snippet <<~SOLUTION, <<~SNIPPET
      =begin
      Leap years.
      =end
      require "date"

      class Year
      end
    SOLUTION
      class Year
      end
    SNIPPET
  end

  def test_skips_require_relative_after_require
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require "set"
      require_relative "helpers"

      def unique(items) = items.to_set
    SOLUTION
      def unique(items) = items.to_set
    SNIPPET
  end

  def test_skips_require_relative
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require_relative "helpers"
      require_relative "shapes"

      def area(width, height) = width * height
    SOLUTION
      def area(width, height) = width * height
    SNIPPET
  end

  def test_skips_require_with_brackets_over_lines
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require(
        "set"
      )
      def unique(items) = items.to_set
    SOLUTION
      def unique(items) = items.to_set
    SNIPPET
  end

  def test_skips_requires_after_comments
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # Helpers
      require "set"
      # More helpers
      require_relative "helpers"

      def unique(items) = items.to_set
    SOLUTION
      def unique(items) = items.to_set
    SNIPPET
  end

  def test_skips_requires
    assert_snippet <<~SOLUTION, <<~SNIPPET
      require "set"
      require "json"

      def unique(items) = items.to_set
    SOLUTION
      def unique(items) = items.to_set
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
      # frozen_string_literal: true

      require "set"
      require_relative "helpers"

      =begin
      Cooks lasagna.
      =end
      class Lasagna
        EXPECTED_MINUTES = 40 # in the oven



        def remaining_minutes(actual)
          # How long is left
          EXPECTED_MINUTES - actual
        end

        def preparation_minutes(layers) = layers * 2
      end
    SOLUTION
      class Lasagna
        EXPECTED_MINUTES = 40

        def remaining_minutes(actual)
          EXPECTED_MINUTES - actual
        end

        def preparation_minutes(layers) = layers * 2
      end
    SNIPPET
  end

  def test_two_fer_with_comments_and_a_require
    assert_snippet <<~'SOLUTION', <<~'SNIPPET'
      # Greets people
      require "set"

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

  def test_acronym_with_a_require_in_a_class
    assert_snippet <<~SOLUTION, <<~SNIPPET
      # frozen_string_literal: true

      # The class
      class Acronym
        require "set"

        def self.abbreviate(phrase)
          phrase.scan(/[A-Z]/).join # one letter per word
        end
      end
    SOLUTION
      class Acronym
        require "set"

        def self.abbreviate(phrase)
          phrase.scan(/[A-Z]/).join
        end
      end
    SNIPPET
  end
end
