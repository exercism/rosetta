require "test_helper"

class CrystalRepresentationOrderTest < RosettaTest
  track "crystal"

  def test_joins_files_in_any_order
    solution = { "helper.cr" => <<~HELPER, "shop.cr" => <<~SHOP }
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
    same = { "lib/aide.cr" => <<~AIDE, "lib/store.cr" => <<~STORE }
      class Helper
        def close
          2
        end
      end
    AIDE
      class Shop
        def open
          1
        end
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

  def test_keeps_constants_where_they_are
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        LIMIT = 1

        def open
          1
        end
      end
    SOLUTION
      class Shop
        def open
          1
        end

        LIMIT = 1
      end
    DIFFERENT
  end

  def test_keeps_the_order_of_statements
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def greet
        puts "Hello"
        puts "Bye"
      end
    SOLUTION
      def greet
        puts "Bye"
        puts "Hello"
      end
    DIFFERENT
  end

  def test_sorts_methods_in_classes
    assert_same_representation <<~SOLUTION, <<~SAME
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
        def close
          2
        end

        def open
          1
        end
      end
    SAME
  end

  def test_sorts_methods_in_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      module Shop
        def self.open
          1
        end

        def self.close
          2
        end
      end
    SOLUTION
      module Shop
        def self.close
          2
        end

        def self.open
          1
        end
      end
    SAME
  end

  def test_sorts_methods_in_structs
    assert_same_representation <<~SOLUTION, <<~SAME
      struct Shop
        def open
          1
        end

        def close
          2
        end
      end
    SOLUTION
      struct Shop
        def close
          2
        end

        def open
          1
        end
      end
    SAME
  end

  def test_sorts_private_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        private def open
          1
        end

        def close
          2
        end
      end
    SOLUTION
      class Shop
        def close
          2
        end

        private def open
          1
        end
      end
    SAME
  end

  def test_sorts_top_level_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      def open
        1
      end

      def close
        2
      end
    SOLUTION
      def close
        2
      end

      def open
        1
      end
    SAME
  end

  def test_sorts_without_looking_at_names
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def open
          1
        end

        def close(count)
          count
        end
      end
    SOLUTION
      class Shop
        def close(total)
          total
        end

        def open
          1
        end
      end
    SAME
  end
end
