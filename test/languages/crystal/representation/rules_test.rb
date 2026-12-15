require "test_helper"

class CrystalRepresentationRulesTest < RosettaTest
  track "crystal"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      module Leap
        def 213is_leap_year?(year)
          year % 4 == 0
        end
      end
    SOLUTION
  end

  def test_code_that_is_empty
    assert_representation <<~SOLUTION.chomp, <<~REPRESENTATION

    SOLUTION
      (expressions)
    REPRESENTATION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds one
      count = 1 # The count
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require "big"
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_ignores_blank_lines_at_start_and_end
    assert_same_representation <<~SOLUTION, <<~SAME




      count = 1



    SOLUTION
      count = 1
    SAME
  end

  def test_ignores_block_style
    assert_same_representation <<~SOLUTION, <<~SAME
      items.map do |item|
        item * 2
      end
    SOLUTION
      items.map { |item| item * 2 }
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      puts(count)
    SOLUTION
      puts count
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (price * 2) + tax
    SOLUTION
      total = price * 2 + tax
    SAME
  end

  def test_ignores_class_getter_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        @@count = 1
        class_getter :count
      end
    SOLUTION
      class Shop
        @@count = 1
        class_getter count
      end
    SAME
  end

  def test_ignores_empty_brackets_after_method_names
    assert_same_representation <<~SOLUTION, <<~SAME
      def greet()
        "Hello"
      end
    SOLUTION
      def greet
        "Hello"
      end
    SAME
  end

  def test_ignores_empty_brackets_on_bare_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      def run
        1
      end

      run()
    SOLUTION
      def run
        1
      end

      run
    SAME
  end

  def test_ignores_empty_brackets_on_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      items.first()
    SOLUTION
      items.first
    SAME
  end

  def test_ignores_getter_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        getter :count
        def initialize(@count : Int32)
        end

        def total
          count
        end
      end
    SOLUTION
      class Shop
        getter count
        def initialize(@count : Int32)
        end

        def total
          count
        end
      end
    SAME
  end

  def test_ignores_if_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      puts count if ready
    SOLUTION
      if ready
        puts count
      end
    SAME
  end

  def test_ignores_indentation
    assert_same_representation <<~SOLUTION, <<~SAME
      def add(left, right)
              left + right
      end
    SOLUTION
      def add(left, right)
        left + right
      end
    SAME
  end

  def test_ignores_operator_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      square = number.**(2)
    SOLUTION
      square = number ** 2
    SAME
  end

  def test_ignores_percent_q_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = %q(Hello)
    SOLUTION
      greeting = "Hello"
    SAME
  end

  def test_ignores_percent_strings
    assert_same_representation <<~SOLUTION, <<~SAME
      greeting = %(Hello world)
    SOLUTION
      greeting = "Hello world"
    SAME
  end

  def test_ignores_percent_w_word_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      colors = %w(red green)
    SOLUTION
      colors = ["red", "green"]
    SAME
  end

  def test_ignores_property_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        property :count
        def initialize(@count : Int32)
        end
      end
    SOLUTION
      class Shop
        property count
        def initialize(@count : Int32)
        end
      end
    SAME
  end

  def test_ignores_quoted_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      kind = :"circle"
    SOLUTION
      kind = :circle
    SAME
  end

  def test_ignores_setter_symbols
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        setter :count
        def initialize(@count : Int32)
        end
      end
    SOLUTION
      class Shop
        setter count
        def initialize(@count : Int32)
        end
      end
    SAME
  end

  def test_ignores_then_in_when
    assert_same_representation <<~SOLUTION, <<~SAME
      case count
      when 1 then "one"
      end
    SOLUTION
      case count
      when 1
        "one"
      end
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      add(left, right,)
    SOLUTION
      add(left, right)
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      sides = [1, 2,]
    SOLUTION
      sides = [1, 2]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1;
    SOLUTION
      count = 1
    SAME
  end

  def test_ignores_trailing_whitespace
    assert_same_representation(
      "count = 1   \ntotal = 2\n",
      <<~SAME
        count = 1
        total = 2
      SAME
    )
  end

  def test_ignores_unless_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      puts count unless ready
    SOLUTION
      unless ready
        puts count
      end
    SAME
  end

  def test_keeps_extra_files
    solution = { "shop.cr" => <<~SHOP }
      class Shop
        def open
          1
        end
      end
    SHOP
    different = { "helper.cr" => <<~HELPER, "shop.cr" => <<~SHOP }
      class Helper
        def close
          2
        end
      end
    HELPER
      class Shop
        def open
          1
        end
      end
    SHOP
    refute_same_representation solution, different
  end

  def test_keeps_if_apart_from_unless
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if ready
        puts count
      end
    SOLUTION
      unless ready
        puts count
      end
    DIFFERENT
  end

  def test_keeps_interpolation_apart_from_text
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      text = "a#{count}"
    SOLUTION
      text = "a"
    DIFFERENT
  end

  def test_keeps_method_bodies_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        def open
          1
        end

        def close
          2
        end
      end
    SOLUTION
      class Shop
        def open
          1
        end

        def close
          3
        end
      end
    DIFFERENT
  end

  def test_keeps_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def pick(first, second)
        first
      end
    SOLUTION
      def pick(first, second)
        second
      end
    DIFFERENT
  end

  def test_keeps_symbols_apart_from_names
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        def total
          count = :alpha
        end
      end
    SOLUTION
      class Shop
        def total
          count = alpha
        end
      end
    DIFFERENT
  end
end
