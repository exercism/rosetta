require "test_helper"

class PythonRepresentationLayoutTest < RosettaTest
  track "python"

  def test_ignores_brackets_around_a_lone_generator
    assert_same_representation <<~SOLUTION, <<~SAME
      total = sum(item * 2 for item in items)
    SOLUTION
      total = sum((item * 2 for item in items))
    SAME
  end

  def test_ignores_brackets_around_conditions
    assert_same_representation <<~SOLUTION, <<~SAME
      if(count > 1):
          total = 1
    SOLUTION
      if count > 1:
          total = 1
    SAME
  end

  def test_ignores_brackets_around_returned_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      def swap(first, second):
          return second, first
    SOLUTION
      def swap(first, second):
          return (second, first)
    SAME
  end

  def test_ignores_brackets_around_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      point = 1, 2
    SOLUTION
      point = (1, 2)
    SAME
  end

  def test_ignores_brackets_around_unpacked_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      first, second = pair
    SOLUTION
      (first, second) = pair
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = (price * count) + tax
    SOLUTION
      total = price * count + tax
    SAME
  end

  def test_ignores_indentation_width
    assert_same_representation <<~SOLUTION, <<~SAME
      def area(width):
        return width * width
    SOLUTION
      def area(width):
          return width * width
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      total = items [0] + len( items )
    SOLUTION
      total = items[0] + len(items)
    SAME
  end

  def test_ignores_line_continuations
    assert_same_representation <<~'SOLUTION', <<~SAME
      total = 1 + \
          2
    SOLUTION
      total = 1 + 2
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

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total = add(1, 2,)
    SOLUTION
      total = add(1, 2)
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      numbers = [1, 2,]
    SOLUTION
      numbers = [1, 2]
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      count = 1;
    SOLUTION
      count = 1
    SAME
  end

  def test_keeps_brackets_around_a_generator_beside_other_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = join((item for item in items), 1)
    SOLUTION
      total = join(item for item in items)
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = price * (count + tax)
    SOLUTION
      total = price * count + tax
    DIFFERENT
  end

  def test_keeps_trailing_commas_in_case_patterns
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      match command:
          case 1,:
              pass
    SOLUTION
      match command:
          case 1:
              pass
    DIFFERENT
  end

  def test_keeps_trailing_commas_in_match_subjects
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      match command,:
          case 1:
              pass
    SOLUTION
      match command:
          case 1:
              pass
    DIFFERENT
  end

  def test_keeps_trailing_commas_in_subscripts
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      item = items[1,]
    SOLUTION
      item = items[1]
    DIFFERENT
  end
end
