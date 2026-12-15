require "test_helper"

class RubyRepresentationNamesTest < RosettaTest
  track "ruby"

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

  def test_renames_block_local_variables
    assert_names(
      <<~SOLUTION,
        items.each { |item; scratch| scratch = item }
      SOLUTION
      placeholders: %w[item scratch],
      unchanged: %w[each]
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

  def test_renames_calls_on_self
    assert_names(
      <<~SOLUTION,
        def total
          1
        end

        self.total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_class_variables
    assert_names(
      <<~SOLUTION,
        @@count = 0
      SOLUTION
      placeholders: %w[@@count],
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
        LIMIT = 3
        puts LIMIT
      SOLUTION
      placeholders: %w[LIMIT],
      unchanged: %w[]
    )
  end

  def test_renames_defined_names_after_a_dot
    assert_names(
      <<~SOLUTION,
        total = items.total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_assignment
    assert_names(
      <<~SOLUTION,
        (left, right), middle = pairs
      SOLUTION
      placeholders: %w[left right middle],
      unchanged: %w[]
    )
  end

  def test_renames_destructured_block_variables
    assert_names(
      <<~SOLUTION,
        pairs.each { |(key, value)| puts key }
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[each puts]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        begin
          run
        rescue ArgumentError => error
          puts error
        end
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run ArgumentError puts]
    )
  end

  def test_renames_global_variables
    assert_names(
      <<~SOLUTION,
        $count = 0
      SOLUTION
      placeholders: %w[$count],
      unchanged: %w[]
    )
  end

  def test_renames_hash_splat_parameters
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

  def test_renames_initialize
    assert_same_representation <<~SOLUTION, <<~SAME
      def initialize(name)
        @name = name
      end
    SOLUTION
      def setup(name)
        @name = name
      end
    SAME
  end

  def test_renames_instance_variables
    assert_names(
      <<~SOLUTION,
        @count = 0
      SOLUTION
      placeholders: %w[@count],
      unchanged: %w[]
    )
  end

  def test_renames_keyword_parameters
    assert_names(
      <<~SOLUTION,
        def greet(name:)
          name
        end

        greet(name: "Ann")
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        double = ->(number) { number * 2 }
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[]
    )
  end

  def test_renames_library_methods_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        def sum(numbers)
          numbers.sum
        end
      SOLUTION
      placeholders: %w[sum numbers],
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

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for item in items do
          puts item
        end
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[puts]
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

  def test_renames_methods
    assert_names(
      <<~SOLUTION,
        def greet
          "Hello"
        end

        puts greet
      SOLUTION
      placeholders: %w[greet],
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
        first, second = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[]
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

  def test_renames_parameter_with_the_name_of_a_variable
    assert_names(
      <<~SOLUTION,
        count = 1

        def add(offset, count)
          offset + count
        end
      SOLUTION
      placeholders: %w[count add offset],
      unchanged: %w[]
    )
  end

  def test_renames_rest_assignment
    assert_names(
      <<~SOLUTION,
        first, *others = list
      SOLUTION
      placeholders: %w[first others],
      unchanged: %w[]
    )
  end

  def test_renames_singleton_methods
    assert_names(
      <<~SOLUTION,
        def self.greet
          "Hello"
        end
      SOLUTION
      placeholders: %w[greet],
      unchanged: %w[]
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

  def test_renames_symbols_that_name_defined_methods
    assert_names(
      <<~SOLUTION,
        def double(number) = number * 2

        numbers.map(&:double)
      SOLUTION
      placeholders: %w[double number],
      unchanged: %w[map]
    )
  end

  def test_renames_symbols_that_name_variables
    assert_names(
      <<~SOLUTION,
        total = 0
        numbers.map(&:total)
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[map]
    )
  end

  def test_renames_to_s
    assert_same_representation <<~SOLUTION, <<~SAME
      def to_s
        "Shop"
      end
    SOLUTION
      def show
        "Shop"
      end
    SAME
  end

  def test_renames_variable_with_the_name_of_a_method
    assert_names(
      <<~SOLUTION,
        def total
          1
        end

        def other
          total = 2
          total
        end
      SOLUTION
      placeholders: %w[total other],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_return
    assert_names(
      <<~SOLUTION,
        def total(count)
          return count
        end
      SOLUTION
      placeholders: %w[total count],
      unchanged: %w[]
    )
  end

  def test_keeps_library_calls
    assert_names(
      <<~SOLUTION,
        name.upcase
      SOLUTION
      placeholders: %w[],
      unchanged: %w[name upcase]
    )
  end

  def test_keeps_library_constants
    assert_names(
      <<~SOLUTION,
        list = Set.new
      SOLUTION
      placeholders: %w[list],
      unchanged: %w[Set new]
    )
  end

  def test_keeps_library_methods
    assert_names(
      <<~SOLUTION,
        items = []
        items.each
      SOLUTION
      placeholders: %w[items],
      unchanged: %w[each]
    )
  end

  def test_keeps_names_given_to_attr_accessor
    assert_names(
      <<~SOLUTION,
        attr_accessor :size
      SOLUTION
      placeholders: %w[],
      unchanged: %w[attr_accessor size]
    )
  end

  def test_keeps_names_given_to_attr_reader
    assert_names(
      <<~SOLUTION,
        attr_reader :size

        def area
          size * 2
        end
      SOLUTION
      placeholders: %w[area],
      unchanged: %w[attr_reader size]
    )
  end

  def test_keeps_names_given_to_attr_writer
    assert_names(
      <<~SOLUTION,
        attr_writer :size
      SOLUTION
      placeholders: %w[],
      unchanged: %w[attr_writer size]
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

  def test_keeps_strings_given_to_attr_reader
    assert_names(
      <<~SOLUTION,
        attr_reader "size", "width"
      SOLUTION
      placeholders: %w[],
      unchanged: %w[attr_reader size width]
    )
  end

  def test_keeps_superclasses_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        class Shop < Base
        end
      SOLUTION
      placeholders: %w[Shop],
      unchanged: %w[Base]
    )
  end

  def test_keeps_global_variables_that_ruby_defines
    assert_names(
      <<~SOLUTION,
        count = $stdout
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[$stdout]
    )
  end

  def test_keeps_the_names_of_attr_readers
    assert_names(
      <<~SOLUTION,
        attr_reader :first

        def initialize(items) = @first = items.first
      SOLUTION
      placeholders: %w[initialize items @first],
      unchanged: %w[attr_reader first]
    )
  end
end
