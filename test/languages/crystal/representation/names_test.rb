require "test_helper"

class CrystalRepresentationNamesTest < RosettaTest
  track "crystal"

  def test_ignores_names
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      def greet(person = "you")
        "Hello, #{person}"
      end
    SOLUTION
      def welcome(who = "you")
        "Hello, #{who}"
      end
    SAME
  end

  def test_renames_abstract_methods
    assert_names(
      <<~SOLUTION,
        abstract class Shape
          abstract def area
        end
      SOLUTION
      placeholders: %w[Shape area],
      unchanged: %w[]
    )
  end

  def test_renames_accessors_called_on_objects
    assert_names(
      <<~SOLUTION,
        class Shop
          property count : Int32
        end

        shop = Shop.new
        shop.count
      SOLUTION
      placeholders: %w[Shop count shop],
      unchanged: %w[Int32 new]
    )
  end

  def test_renames_aliases
    assert_names(
      <<~SOLUTION,
        alias Count = Int32
      SOLUTION
      placeholders: %w[Count],
      unchanged: %w[Int32]
    )
  end

  def test_renames_block_parameters
    assert_names(
      <<~SOLUTION,
        def each_item(&block)
          block
        end
      SOLUTION
      placeholders: %w[each_item block],
      unchanged: %w[]
    )
  end

  def test_renames_block_variables
    assert_names(
      <<~SOLUTION,
        items.each { |item| puts item }
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[each puts]
    )
  end

  def test_renames_class_methods
    assert_names(
      <<~SOLUTION,
        class Shop
          def self.greet
            "Hello"
          end
        end
      SOLUTION
      placeholders: %w[Shop greet],
      unchanged: %w[]
    )
  end

  def test_renames_class_variables
    assert_names(
      <<~SOLUTION,
        @@count = 0
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Shop
        end
      SOLUTION
      placeholders: %w[Shop],
      unchanged: %w[]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        LIMIT = 10
        puts LIMIT
      SOLUTION
      placeholders: %w[LIMIT],
      unchanged: %w[puts]
    )
  end

  def test_renames_double_splat_parameters
    assert_names(
      <<~SOLUTION,
        def build(**options)
          options
        end
      SOLUTION
      placeholders: %w[build options],
      unchanged: %w[]
    )
  end

  def test_renames_enums
    assert_names(
      <<~SOLUTION,
        enum Color
          Red
          Green = 2
        end
      SOLUTION
      placeholders: %w[Color Red Green],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        begin
          run
        rescue error : ArgumentError
          puts error
        end
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run ArgumentError puts]
    )
  end

  def test_renames_forall_type_variables
    assert_names(
      <<~SOLUTION,
        def first(items : Array(T)) forall T
          items.first
        end
      SOLUTION
      placeholders: %w[first items T],
      unchanged: %w[Array]
    )
  end

  def test_renames_generic_classes
    assert_names(
      <<~SOLUTION,
        class Box(T)
        end
      SOLUTION
      placeholders: %w[Box T],
      unchanged: %w[]
    )
  end

  def test_renames_getters_with_their_instance_variables
    assert_names(
      <<~SOLUTION,
        class Shop
          getter count : Int32 = 0

          def total
            @count
          end
        end
      SOLUTION
      placeholders: %w[Shop count total],
      unchanged: %w[Int32]
    )
  end

  def test_renames_instance_variables_given_to_initialize
    assert_names(
      <<~SOLUTION,
        class Shop
          def initialize(@count : Int32)
          end

          def total
            @count
          end
        end
      SOLUTION
      placeholders: %w[Shop total count initialize],
      unchanged: %w[Int32]
    )
  end

  def test_renames_instance_variables
    assert_names(
      <<~SOLUTION,
        @count = 0
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_library_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        class Shop
          def sum
            1
          end
        end
      SOLUTION
      placeholders: %w[Shop sum],
      unchanged: %w[]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        price = 3
        total = price * 2
      SOLUTION
      placeholders: %w[price total],
      unchanged: %w[]
    )
  end

  def test_renames_macros
    assert_names(
      <<~SOLUTION,
        macro define(name)
        end
      SOLUTION
      placeholders: %w[define name],
      unchanged: %w[]
    )
  end

  def test_renames_method_parameters
    assert_names(
      <<~SOLUTION,
        def add(left, right)
          left + right
        end
      SOLUTION
      placeholders: %w[add left right],
      unchanged: %w[]
    )
  end

  def test_renames_methods_called_with_an_implicit_object
    assert_names(
      <<~SOLUTION,
        def double(number)
          number * 2
        end

        numbers.map(&.double)
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[map]
    )
  end

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        def greet
          "Hello"
        end

        puts greet
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[puts]
    )
  end

  def test_renames_modules_with_paths
    assert_names(
      <<~SOLUTION,
        module Shop::Counting
        end
      SOLUTION
      placeholders: %w[Shop Counting],
      unchanged: %w[]
    )
  end

  def test_renames_modules
    assert_names(
      <<~SOLUTION,
        module Shop
        end
      SOLUTION
      placeholders: %w[Shop],
      unchanged: %w[]
    )
  end

  def test_renames_multiple_assignment
    assert_names(
      <<~SOLUTION,
        first, second = 1, 2
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[]
    )
  end

  def test_renames_names_used_in_another_file
    solution = { "Helpers.cr" => <<~HELPERS, "Leap.cr" => <<~LEAP }
      module Helpers
        def mod(left, right)
          left % right
        end
      end
    HELPERS
      class Leap
        extend Helpers

        def is_leap_year?(year)
          mod(year, 4)
        end
      end
    LEAP
    same = { "helper_methods.cr" => <<~HELPER_METHODS, "main.cr" => <<~MAIN }
      module Tools
        def remainder(first, second)
          first % second
        end
      end
    HELPER_METHODS
      class Check
        extend Tools

        def leap?(number)
          remainder(number, 4)
        end
      end
    MAIN
    assert_same_representation solution, same
  end

  def test_renames_names_wherever_they_appear
    assert_names(
      <<~SOLUTION,
        class Shop
          def open
            1
          end
        end

        Shop.new.open
      SOLUTION
      placeholders: %w[Shop open],
      unchanged: %w[new]
    )
  end

  def test_renames_operator_assignment
    assert_names(
      <<~SOLUTION,
        total += 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_optional_parameters
    assert_names(
      <<~SOLUTION,
        def greet(name = "you")
          name
        end
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_paths_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        module Shop
          class Box
          end
        end

        Shop::Box.new
      SOLUTION
      placeholders: %w[Shop Box],
      unchanged: %w[new]
    )
  end

  def test_renames_paths_from_the_top
    assert_names(
      <<~SOLUTION,
        class Box
        end

        ::Box.new
      SOLUTION
      placeholders: %w[Box],
      unchanged: %w[new]
    )
  end

  def test_renames_properties_and_instance_variables
    assert_names(
      <<~SOLUTION,
        class Shop
          property count : Int32 = 0

          def total
            @count
          end
        end
      SOLUTION
      placeholders: %w[Shop count total],
      unchanged: %w[Int32]
    )
  end

  def test_renames_setters_with_their_instance_variables
    assert_names(
      <<~SOLUTION,
        class Shop
          setter count : Int32 = 0

          def total
            @count
          end
        end
      SOLUTION
      placeholders: %w[Shop count total],
      unchanged: %w[Int32]
    )
  end

  def test_renames_splat_parameters
    assert_names(
      <<~SOLUTION,
        def total(*numbers)
          numbers
        end
      SOLUTION
      placeholders: %w[total numbers],
      unchanged: %w[]
    )
  end

  def test_renames_structs
    assert_names(
      <<~SOLUTION,
        struct Point
        end
      SOLUTION
      placeholders: %w[Point],
      unchanged: %w[]
    )
  end

  def test_renames_to_s
    assert_same_representation <<~SOLUTION, <<~SAME
      class Shop
        def to_s
          "Shop"
        end
      end
    SOLUTION
      class Shop
        def show
          "Shop"
        end
      end
    SAME
  end

  def test_renames_type_declarations
    assert_names(
      <<~SOLUTION,
        total : Int32 = 0
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[Int32]
    )
  end

  def test_renames_type_variables
    assert_names(
      <<~SOLUTION,
        class Box(T)
          def first(items : Array(T)) : T
            items.first
          end
        end
      SOLUTION
      placeholders: %w[Box T first items],
      unchanged: %w[Array]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        items = [] of Int32
        items.each
      SOLUTION
      placeholders: %w[items],
      unchanged: %w[Int32 each]
    )
  end

  def test_keeps_library_paths
    assert_names(
      <<~SOLUTION,
        value = Math::PI
      SOLUTION
      placeholders: %w[value],
      unchanged: %w[Math PI]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        puts Math.sqrt(count)
      SOLUTION
      placeholders: %w[],
      unchanged: %w[puts Math sqrt count]
    )
  end
end
