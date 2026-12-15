require "test_helper"

class PythonRepresentationRulesTest < RosettaTest
  track "python"

  def test_ignores_nested_list_patterns_in_case
    assert_same_representation <<~SOLUTION, <<~SAME
      match command:
          case [[first, second], third]:
              pass
    SOLUTION
      match command:
          case ((first, second), third):
              pass
    SAME
  end

  def test_keeps_async_apart_from_sync
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def fetch(path):
          return path
    SOLUTION
      async def fetch(path):
          return path
    DIFFERENT
  end

  def test_keeps_elif_apart_from_else_if
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if width > 2:
          area = 1
      elif width > 1:
          area = 2
    SOLUTION
      if width > 2:
          area = 1
      else:
          if width > 1:
              area = 2
    DIFFERENT
  end

  def test_keeps_ellipsis_apart_from_pass
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def nothing():
          pass
    SOLUTION
      def nothing():
          ...
    DIFFERENT
  end

  def test_keeps_list_targets_apart_from_tuple_targets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      [first, second] = pair
    SOLUTION
      (first, second) = pair
    DIFFERENT
  end

  def test_keeps_the_start_of_a_slice_apart_from_the_end
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      head = items[1:]
    SOLUTION
      head = items[:1]
    DIFFERENT
  end

  def test_keeps_tuples_of_one_apart_from_their_item
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      point = (1,)
    SOLUTION
      point = 1
    DIFFERENT
  end

  def test_ignores_list_patterns_in_case
    assert_same_representation <<~SOLUTION, <<~SAME
      match command:
          case [first, second]:
              pass
    SOLUTION
      match command:
          case (first, second):
              pass
    SAME
  end

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      def area(width
    SOLUTION
  end
end
