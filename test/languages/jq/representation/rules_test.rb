require "test_helper"

class JqRepresentationRulesTest < RosettaTest
  track "jq"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      .name | (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Says whether the year is a leap year
      .year % 4 == 0 # Divides by 4
    SOLUTION
      .year % 4 == 0
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import "lib" as lib;
      .year
    SOLUTION
      .year
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      include "lib";
      .year
    SOLUTION
      .year
    SAME
  end

  def test_ignores_a_field_of_a_field_written_as_an_index
    assert_same_representation <<~SOLUTION, <<~SAME
      .a.b
    SOLUTION
      .a["b"]
    SAME
  end

  def test_ignores_a_field_with_a_space_written_as_a_quoted_field
    assert_same_representation <<~SOLUTION, <<~SAME
      ."optional ingredients"
    SOLUTION
      .["optional ingredients"]
    SAME
  end

  def test_ignores_a_field_written_as_a_quoted_field
    assert_same_representation <<~SOLUTION, <<~SAME
      .name
    SOLUTION
      ."name"
    SAME
  end

  def test_ignores_a_field_written_as_an_index
    assert_same_representation <<~SOLUTION, <<~SAME
      .name
    SOLUTION
      .["name"]
    SAME
  end

  def test_ignores_a_question_mark_written_as_try
    assert_same_representation <<~SOLUTION, <<~SAME
      .name?
    SOLUTION
      try .name
    SAME
  end

  def test_ignores_an_elif_written_as_an_if_in_an_else
    assert_same_representation <<~SOLUTION, <<~SAME
      if . then 1 elif .name then 2 else 3 end
    SOLUTION
      if . then 1 else if .name then 2 else 3 end end
    SAME
  end

  def test_ignores_an_if_without_an_else
    assert_same_representation <<~SOLUTION, <<~SAME
      if . then 1 end
    SOLUTION
      if . then 1 else . end
    SAME
  end

  def test_ignores_brackets_around_an_index
    assert_same_representation <<~SOLUTION, <<~SAME
      .[(.name | length)]
    SOLUTION
      .[.name | length]
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      {name: (.title)}
    SOLUTION
      {name: .title}
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      def double:
        . * 2
      ;
    SOLUTION
      def double: .*2;
    SAME
  end

  def test_ignores_spaces_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      [1,2,3]
    SOLUTION
      [ 1, 2, 3 ]
    SAME
  end

  def test_keeps_a_field_of_a_field_apart_from_a_pipe
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .a.b
    SOLUTION
      .a | .b
    DIFFERENT
  end

  def test_keeps_a_slice_from_the_start_apart_from_a_slice_to_the_end
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .[1:]
    SOLUTION
      .[:1]
    DIFFERENT
  end

  def test_keeps_adding_apart_from_subtracting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      . + 1
    SOLUTION
      . - 1
    DIFFERENT
  end

  def test_keeps_alternative_patterns_apart_from_one_pattern
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      . as [$a, $b] | $a
    SOLUTION
      . as [$a] ?// $b | $a
    DIFFERENT
  end

  def test_keeps_alternatives_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .name // 1
    SOLUTION
      .name or 1
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      (. + 1) * 2
    SOLUTION
      . + 1 * 2
    DIFFERENT
  end

  def test_keeps_fields
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .name
    SOLUTION
      .title
    DIFFERENT
  end

  def test_keeps_iterating_apart_from_the_input
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .[]
    SOLUTION
      .
    DIFFERENT
  end

  def test_keeps_the_branches_of_an_if_in_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if . then 1 else 2 end
    SOLUTION
      if . then 2 else 1 end
    DIFFERENT
  end

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def first: 1;
      def second: 2;
    SOLUTION
      def second: 2;
      def first: 1;
    DIFFERENT
  end

  def test_keeps_try_apart_from_try_with_catch
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      try .name
    SOLUTION
      try .name catch 1
    DIFFERENT
  end

  def test_keeps_updating_apart_from_assigning
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      .name |= 1
    SOLUTION
      .name = 1
    DIFFERENT
  end
end
