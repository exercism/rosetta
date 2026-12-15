require "test_helper"

class AwkRepresentationRulesTest < RosettaTest
  track "awk"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      { x = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      #!/usr/bin/awk -f
      # Says hello
      END { print "hi" } # The greeting
    SOLUTION
      END { print "hi" }
    SAME
  end

  def test_drops_include_below_other_code
    assert_same_representation <<~SOLUTION, <<~SAME
      { print $1 }
      @include "array-utils.awk"
    SOLUTION
      { print $1 }
    SAME
  end

  def test_drops_includes
    assert_same_representation <<~SOLUTION, <<~SAME
      @include "array-utils.awk"
      { print $1 }
    SOLUTION
      { print $1 }
    SAME
  end

  def test_drops_load
    assert_same_representation <<~SOLUTION, <<~SAME
      @load "ordchr"
      { print $1 }
    SOLUTION
      { print $1 }
    SAME
  end

  def test_ignores_a_backslash_at_the_end_of_a_line
    assert_same_representation <<~'SOLUTION', <<~SAME
      { x = 1 + \
        2 }
    SOLUTION
      { x = 1 + 2 }
    SAME
  end

  def test_ignores_brackets_after_length
    assert_same_representation <<~SOLUTION, <<~SAME
      { print length }
    SOLUTION
      { print length() }
    SAME
  end

  def test_ignores_brackets_around_a_field_name
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = $(NF) }
    SOLUTION
      { x = $NF }
    SAME
  end

  def test_ignores_brackets_around_the_arguments_of_print
    assert_same_representation <<~SOLUTION, <<~SAME
      { print(a, b) }
    SOLUTION
      { print a, b }
    SAME
  end

  def test_ignores_brackets_around_the_arguments_of_printf
    assert_same_representation <<~'SOLUTION', <<~'SAME'
      { printf("%s\n", $1) }
    SOLUTION
      { printf "%s\n", $1 }
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = (price * count) + tax }
    SOLUTION
      { x = price * count + tax }
    SAME
  end

  def test_ignores_double_brackets_around_a_condition
    assert_same_representation <<~SOLUTION, <<~SAME
      { if ((a)) print a }
    SOLUTION
      { if (a) print a }
    SAME
  end

  def test_ignores_empty_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1;; print x }
    SOLUTION
      { x = 1; print x }
    SAME
  end

  def test_ignores_func
    assert_same_representation <<~SOLUTION, <<~SAME
      func area(width, height) { return width * height }
    SOLUTION
      function area(width, height) { return width * height }
    SAME
  end

  def test_ignores_semicolons_between_rules
    assert_same_representation <<~SOLUTION, <<~SAME
      BEGIN { x = 1 }; END { print x }
    SOLUTION
      BEGIN { x = 1 }
      END { print x }
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1; print x }
    SOLUTION
      {
        x = 1
        print x
      }
    SAME
  end

  def test_ignores_string_escapes
    assert_same_representation <<~'SOLUTION', <<~SAME
      { x = "a\tb" }
    SOLUTION
      { x = "a	b" }
    SAME
  end

  def test_ignores_trailing_semicolons
    assert_same_representation <<~SOLUTION, <<~SAME
      { x = 1; print x; }
    SOLUTION
      { x = 1; print x }
    SAME
  end

  def test_keeps_a_pattern_apart_from_a_pattern_with_an_empty_action
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      /x/
    SOLUTION
      /x/ {}
    DIFFERENT
  end

  def test_keeps_a_redirect_apart_from_a_comparison
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { print a > "out.txt" }
    SOLUTION
      { print (a > "out.txt") }
    DIFFERENT
  end

  def test_keeps_adding_apart_from_subtracting
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = x + 1 }
    SOLUTION
      { x = x - 1 }
    DIFFERENT
  end

  def test_keeps_an_empty_loop_condition_apart_from_an_empty_update
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { for (;i < 3;) x++ }
    SOLUTION
      { for (i < 3;;) x++ }
    DIFFERENT
  end

  def test_keeps_an_empty_loop_start_apart_from_an_empty_condition
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { for (;;i++) x++ }
    SOLUTION
      { for (i++;;) x++ }
    DIFFERENT
  end

  def test_keeps_brackets_around_joined_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = a (b c) }
    SOLUTION
      { x = a b c }
    DIFFERENT
  end

  def test_keeps_brackets_in_a_field_index
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = $(i + 1) }
    SOLUTION
      { x = $i + 1 }
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = (price + tax) * count }
    SOLUTION
      { x = price + tax * count }
    DIFFERENT
  end

  def test_keeps_comment_markers_in_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { print "#" $1 }
    SOLUTION
      { print "" $1 }
    DIFFERENT
  end

  def test_keeps_counting_after_use_apart_from_counting_before_use
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x++ }
    SOLUTION
      { ++x }
    DIFFERENT
  end

  def test_keeps_fields_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { print $1 }
    SOLUTION
      { print $2 }
    DIFFERENT
  end

  def test_keeps_groups_in_regular_expressions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      /(a|b)/
    SOLUTION
      /a|b/
    DIFFERENT
  end

  def test_keeps_length_apart_from_length_of_a_field
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { print length }
    SOLUTION
      { print length($1) }
    DIFFERENT
  end

  def test_keeps_namespace
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      @namespace "shapes"
      { print $1 }
    SOLUTION
      { print $1 }
    DIFFERENT
  end

  def test_keeps_octal_escapes
    refute_same_representation <<~'SOLUTION', <<~DIFFERENT
      { x = "a\101" }
    SOLUTION
      { x = "aA" }
    DIFFERENT
  end

  def test_keeps_print_with_commas_apart_from_joined_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { print a, b }
    SOLUTION
      { print a b }
    DIFFERENT
  end

  def test_keeps_regular_expressions_apart_from_strings
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      $0 ~ /a/ { print }
    SOLUTION
      $0 ~ "a" { print }
    DIFFERENT
  end

  def test_keeps_strings_apart_from_numbers
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      { x = "1" }
    SOLUTION
      { x = 1 }
    DIFFERENT
  end

  def test_keeps_the_text_of_regular_expressions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      /a+/
    SOLUTION
      /a*/
    DIFFERENT
  end

  def test_reads_escaped_quotes
    assert_representation <<~'SOLUTION', <<~'REPRESENTATION'
      { x = "say \"hi\"" }
    SOLUTION
      (program
        (rule
          (statement_list
            (expression_statement
              (assignment_expression PLACEHOLDER_1 = "say \"hi\"")))))

      PLACEHOLDER_1: x
    REPRESENTATION
  end
end
