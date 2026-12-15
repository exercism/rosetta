require "test_helper"

class RubyRepresentationRulesTest < RosettaTest
  track "ruby"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      def greet(
    SOLUTION
  end

  def test_code_that_is_missing_an_end
    assert_parse_error <<~SOLUTION
      def greet
        "Hello"
    SOLUTION
  end

  def test_code_that_nests_too_deeply
    assert_unrepresentable("[" * 2_000 + "]" * 2_000, "too_deep")
  end

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      =begin
      Adds one
      =end
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds one
      count = 1 # The count
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_require_relative
    assert_same_representation <<~SOLUTION, <<~SAME
      require_relative "helpers"
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      require "set"
      count = 1
    SOLUTION
      count = 1
    SAME
  end

  def test_drops_text_after_end_marker
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1
      __END__
      Some notes
    SOLUTION
      count = 1
    SAME
  end

  def test_ignores_and
    assert_same_representation <<~SOLUTION, <<~SAME
      if left and right
        count += 1
      end
    SOLUTION
      if left && right
        count += 1
      end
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

  def test_ignores_brackets_after_not
    assert_same_representation <<~SOLUTION, <<~SAME
      ready = !(left)
    SOLUTION
      ready = !left
    SAME
  end

  def test_ignores_brackets_after_return
    assert_same_representation <<~SOLUTION, <<~SAME
      def total(count)
        return(count)
      end
    SOLUTION
      def total(count)
        return count
      end
    SAME
  end

  def test_ignores_brackets_after_super
    assert_same_representation <<~SOLUTION, <<~SAME
      def total(count)
        super(count)
      end
    SOLUTION
      def total(count)
        super count
      end
    SAME
  end

  def test_ignores_brackets_after_yield
    assert_same_representation <<~SOLUTION, <<~SAME
      def each_item
        yield(item)
      end
    SOLUTION
      def each_item
        yield item
      end
    SAME
  end

  def test_ignores_brackets_around_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      puts(count)
    SOLUTION
      puts count
    SAME
  end

  def test_ignores_brackets_around_lambda_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      double = -> number { number * 2 }
    SOLUTION
      double = ->(number) { number * 2 }
    SAME
  end

  def test_ignores_brackets_around_parameters
    assert_same_representation <<~SOLUTION, <<~SAME
      def add left, right
        left + right
      end
    SOLUTION
      def add(left, right)
        left + right
      end
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (price * 2) + tax
    SOLUTION
      total = price * 2 + tax
    SAME
  end

  def test_ignores_double_colons_before_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      count = Shop::total
    SOLUTION
      count = Shop.total
    SAME
  end

  def test_ignores_elsif
    assert_same_representation <<~SOLUTION, <<~SAME
      if left
        1
      elsif right
        2
      end
    SOLUTION
      if left
        1
      else
        if right
          2
        end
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
      run()
    SOLUTION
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

  def test_ignores_empty_brackets_on_lambdas
    assert_same_representation <<~SOLUTION, <<~SAME
      greet = -> { "Hello" }
    SOLUTION
      greet = ->() { "Hello" }
    SAME
  end

  def test_ignores_empty_else
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready
        puts count
      else
      end
    SOLUTION
      if ready
        puts count
      end
    SAME
  end

  def test_ignores_endless_methods
    assert_same_representation <<~SOLUTION, <<~SAME
      def double(number) = number * 2
    SOLUTION
      def double(number)
        number * 2
      end
    SAME
  end

  def test_ignores_hash_rockets
    assert_same_representation <<~SOLUTION, <<~SAME
      shape = { :sides => 4 }
    SOLUTION
      shape = { sides: 4 }
    SAME
  end

  def test_ignores_hash_shorthand
    assert_same_representation <<~SOLUTION, <<~SAME
      shape = { sides: }
    SOLUTION
      shape = { sides: sides }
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

  def test_ignores_implicit_call
    assert_same_representation <<~SOLUTION, <<~SAME
      double.(count)
    SOLUTION
      double.call(count)
    SAME
  end

  def test_ignores_lambda_style
    assert_same_representation <<~SOLUTION, <<~SAME
      double = ->(number) { number * 2 }
    SOLUTION
      double = lambda { |number| number * 2 }
    SAME
  end

  def test_ignores_lambda_with_do_block
    assert_same_representation <<~SOLUTION, <<~SAME
      greet = -> do "Hello" end
    SOLUTION
      greet = lambda { "Hello" }
    SAME
  end

  def test_ignores_layout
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

  def test_ignores_line_breaks_after_dots
    assert_same_representation <<~SOLUTION, <<~SAME
      names = items.
        first
    SOLUTION
      names = items.first
    SAME
  end

  def test_ignores_line_breaks_in_method_chains
    assert_same_representation <<~SOLUTION, <<~SAME
      names = items.map(&:name)
                   .sort
    SOLUTION
      names = items.map(&:name).sort
    SAME
  end

  def test_ignores_not
    assert_same_representation <<~SOLUTION, <<~SAME
      if not ready
        count += 1
      end
    SOLUTION
      if !ready
        count += 1
      end
    SAME
  end

  def test_ignores_or
    assert_same_representation <<~SOLUTION, <<~SAME
      if left or right
        count += 1
      end
    SOLUTION
      if left || right
        count += 1
      end
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1; total = 2
    SOLUTION
      count = 1
      total = 2
    SAME
  end

  def test_ignores_ternaries
    assert_same_representation <<~SOLUTION, <<~SAME
      label = ready ? "yes" : "no"
    SOLUTION
      label = if ready
        "yes"
      else
        "no"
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

  def test_ignores_then
    assert_same_representation <<~SOLUTION, <<~SAME
      if ready then 1 end
    SOLUTION
      if ready
        1
      end



    SAME
  end

  def test_ignores_trailing_commas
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

  def test_ignores_unless_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      puts count unless ready
    SOLUTION
      unless ready
        puts count
      end
    SAME
  end

  def test_ignores_unless_with_else
    assert_same_representation <<~SOLUTION, <<~SAME
      unless ready
        1
      else
        2
      end
    SOLUTION
      if ready
        2
      else
        1
      end
    SAME
  end

  def test_ignores_until_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      count += 1 until count > 10
    SOLUTION
      until count > 10
        count += 1
      end
    SAME
  end

  def test_ignores_while_modifiers
    assert_same_representation <<~SOLUTION, <<~SAME
      count += 1 while count < 10
    SOLUTION
      while count < 10
        count += 1
      end
    SAME
  end

  def test_keeps_array_patterns_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      case pair
      in [first]
        first
      end
    SOLUTION
      case pair
      in first
        first
      end
    DIFFERENT
  end

  def test_keeps_begin_while_apart_from_while
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      begin
        count += 1
      end while count < 10
    SOLUTION
      while count < 10
        count += 1
      end
    DIFFERENT
  end

  def test_keeps_block_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      names = items.map(&block)
    SOLUTION
      names = items.map(block)
    DIFFERENT
  end

  def test_keeps_block_local_variables_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      items.each { |item; scratch| scratch = item }
    SOLUTION
      items.each { |item, scratch| scratch = item }
    DIFFERENT
  end

  def test_keeps_class_self_methods_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      class Shop
        def self.open = 1
      end
    SOLUTION
      class Shop
        class << self
          def open = 1
        end
      end
    DIFFERENT
  end

  def test_keeps_constants_apart_from_methods
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = Shop::LIMIT
    SOLUTION
      total = Shop.limit
    DIFFERENT
  end

  def test_keeps_constants_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1
    SOLUTION
      COUNT = 1
    DIFFERENT
  end

  def test_keeps_exclusive_ranges_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      span = left...right
    SOLUTION
      span = left..right
    DIFFERENT
  end

  def test_keeps_explicit_returns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total(count)
        return count
      end
    SOLUTION
      def total(count)
        count
      end
    DIFFERENT
  end

  def test_keeps_files_that_hold_extra_code
    solution = { "shop.rb" => <<~SHOP }
      class Shop
        def open = 1
      end
    SHOP
    different = { "helper.rb" => <<~HELPER, "shop.rb" => <<~SHOP }
      class Helper
        def close = 2
      end
    HELPER
      class Shop
        def open = 1
      end
    SHOP
    refute_same_representation solution, different
  end

  def test_keeps_for_loops_apart_from_each
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for item in items do
        puts item
      end
    SOLUTION
      items.each { |item| puts item }
    DIFFERENT
  end

  def test_keeps_global_variables_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1
    SOLUTION
      $count = 1
    DIFFERENT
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

  def test_keeps_instance_variables_apart_from_global_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @count = 1
    SOLUTION
      $count = 1
    DIFFERENT
  end

  def test_keeps_instance_variables_apart_from_variables
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count = 1
    SOLUTION
      @count = 1
    DIFFERENT
  end

  def test_keeps_lambdas_apart_from_procs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      greet = lambda { |name| name }
    SOLUTION
      greet = proc { |name| name }
    DIFFERENT
  end

  def test_keeps_multiple_assignment_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first, second = 1, 2
    SOLUTION
      first = 1
      second = 2
    DIFFERENT
  end

  def test_keeps_or_assignment_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count ||= 1
    SOLUTION
      count = count || 1
    DIFFERENT
  end

  def test_keeps_safe_navigation_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      name&.upcase
    SOLUTION
      name.upcase
    DIFFERENT
  end

  def test_keeps_self_calls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total
        self.count
      end
    SOLUTION
      def total
        count
      end
    DIFFERENT
  end

  def test_keeps_shell_commands_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      output = `ls`
    SOLUTION
      output = "ls"
    DIFFERENT
  end

  def test_keeps_splats_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      all = [*left, *right]
    SOLUTION
      all = [left, right]
    DIFFERENT
  end

  def test_keeps_super_with_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      super()
    SOLUTION
      super
    DIFFERENT
  end

  def test_keeps_trailing_commas_in_block_parameters
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pairs.each { |first,| puts first }
    SOLUTION
      pairs.each { |first| puts first }
    DIFFERENT
  end
end
