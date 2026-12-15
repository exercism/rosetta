require "test_helper"

class RubyRepresentationOrderTest < RosettaTest
  track "ruby"

  def test_ends_a_visibility_line_at_the_next_one
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def open = 1
        protected
        def close = 2
        public
        def clean = 3
      end
    SOLUTION
      class Shop
        def open = 1
        protected def close = 2
        public def clean = 3
      end
    SAME
  end

  def test_ignores_private_with_nothing_after
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def open = 1
        private
      end
    SOLUTION
      class Shop
        def open = 1
      end
    SAME
  end

  def test_ignores_the_order_of_regex_options
    assert_same_representation <<~SOLUTION, <<~SAME
      pattern = /ab+/mi
    SOLUTION
      pattern = /ab+/im
    SAME
  end

  def test_ignores_visibility_before_constants
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        private
        LIMIT = 1
      end
    SOLUTION
      class Shop
        LIMIT = 1
      end
    SAME
  end

  def test_joins_files_in_any_order
    solution = { "helper.rb" => <<~HELPER, "shop.rb" => <<~SHOP }
      class Helper
        def close = 2
      end
    HELPER
      class Shop
        def open = 1
      end
    SHOP
    same = { "lib/aide.rb" => <<~AIDE, "lib/store.rb" => <<~STORE }
      class Helper
        def close = 2
      end
    AIDE
      class Shop
        def open = 1
      end
    STORE
    assert_same_representation solution, same
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (price + tax) * 2
    SOLUTION
      total = price + tax * 2
    DIFFERENT
  end

  def test_keeps_the_order_of_arrays
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sides = [1, 2]
    SOLUTION
      sides = [2, 1]
    DIFFERENT
  end

  def test_keeps_the_order_of_statements_in_the_program
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      puts "Hello"
      puts "Bye"
    SOLUTION
      puts "Bye"
      puts "Hello"
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greet(name)
        prefix = "Hello"
        puts prefix
      end
    SOLUTION
      def greet(name)
        puts prefix
        prefix = "Hello"
      end
    DIFFERENT
  end

  def test_keeps_visibility_of_attributes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        private
        attr_reader :size
      end
    SOLUTION
      class Shop
        attr_reader :size
      end
    DIFFERENT
  end

  def test_keeps_visibility_of_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        private
        def open = 1
      end
    SOLUTION
      class Shop
        def open = 1
      end
    DIFFERENT
  end

  def test_keeps_visibility_when_methods_move
    solution = <<~SOLUTION
      class Shop
        def open = 1
        private
        def close = 2
      end
    SOLUTION
    assert_same_representation solution, <<~SAME
      class Shop
        private def close = 2
        def open = 1
      end
    SAME
    refute_same_representation solution, <<~DIFFERENT
      class Shop
        def close = 2
        private
        def open = 1
      end
    DIFFERENT
  end

  def test_sorts_constants_with_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop
        def self.open = 1
        LIMIT = 2
      end
    SOLUTION
      module Shop
        LIMIT = 2
        def self.open = 1
      end
    SAME
  end

  def test_sorts_hash_keys
    assert_same_representation <<~SOLUTION, <<~SAME
      shape = { sides: 4, color: "red" }
    SOLUTION
      shape = { color: "red", sides: 4 }
    SAME
  end

  def test_sorts_methods_in_classes
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def open = 1
        def close = 2
      end
    SOLUTION
      class Shop
        def close = 2
        def open = 1
      end
    SAME
  end

  def test_sorts_methods_in_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop
        def self.open = 1
        def self.close = 2
      end
    SOLUTION
      module Shop
        def self.close = 2
        def self.open = 1
      end
    SAME
  end

  def test_sorts_without_looking_at_names
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def open = 1
        def close(count) = count
      end
    SOLUTION
      class Shop
        def close(total) = total
        def open = 1
      end
    SAME
  end

  def test_treats_private_before_a_method_like_a_private_line
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        private def close = 1
      end
    SOLUTION
      class Shop
        private
        def close = 1
      end
    SAME
  end

  def test_treats_protected_before_a_method_like_a_protected_line
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        protected def close = 1
      end
    SOLUTION
      class Shop
        protected
        def close = 1
      end
    SAME
  end

  def test_treats_public_before_a_method_like_a_public_line
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        public def close = 1
      end
    SOLUTION
      class Shop
        public
        def close = 1
      end

    SAME
  end
end
