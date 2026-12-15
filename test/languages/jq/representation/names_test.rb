require "test_helper"

class JqRepresentationNamesTest < RosettaTest
  track "jq"

  def test_keeps_a_variable_apart_from_a_function_with_the_same_name
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      def total: 1;
      . as $total | total + $total
    SOLUTION
      def total: 1;
      . as $total | total + total
    DIFFERENT
  end

  def test_keeps_built_in_functions
    assert_names(
      <<~SOLUTION,
        .items | length
      SOLUTION
      placeholders: %w[],
      unchanged: %w[length]
    )
  end

  def test_keeps_environment_variables
    assert_names(
      <<~SOLUTION,
        $ENV.HOME
      SOLUTION
      placeholders: %w[],
      unchanged: %w[ENV]
    )
  end

  def test_keeps_functions_from_imported_modules
    assert_names(
      <<~SOLUTION,
        import "lib" as lib;
        lib::double
      SOLUTION
      placeholders: %w[],
      unchanged: %w[double]
    )
  end

  def test_keeps_the_key_of_a_variable_in_an_object
    assert_names(
      <<~SOLUTION,
        . as $name | {$name}
      SOLUTION
      placeholders: %w[$name],
      unchanged: %w[name]
    )
  end

  def test_renames_filter_parameters
    assert_names(
      <<~SOLUTION,
        def apply(f): f | f;
      SOLUTION
      placeholders: %w[apply f],
      unchanged: %w[]
    )
  end

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        def double: . * 2;
        double
      SOLUTION
      placeholders: %w[double],
      unchanged: %w[]
    )
  end

  def test_renames_labels
    assert_names(
      <<~SOLUTION,
        label $out | .[] | if . > 3 then ., break $out else . end
      SOLUTION
      placeholders: %w[$out],
      unchanged: %w[]
    )
  end

  def test_renames_value_parameters
    assert_names(
      <<~SOLUTION,
        def add($left; $right): $left + $right;
      SOLUTION
      placeholders: %w[add $left $right],
      unchanged: %w[]
    )
  end

  def test_renames_variables_bound_by_as
    assert_names(
      <<~SOLUTION,
        . as $count | $count + 1
      SOLUTION
      placeholders: %w[$count],
      unchanged: %w[]
    )
  end

  def test_renames_variables_bound_by_foreach
    assert_names(
      <<~SOLUTION,
        foreach .[] as $item (0; . + $item)
      SOLUTION
      placeholders: %w[$item],
      unchanged: %w[]
    )
  end

  def test_renames_variables_bound_by_reduce
    assert_names(
      <<~SOLUTION,
        reduce .[] as $item (0; . + $item)
      SOLUTION
      placeholders: %w[$item],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_array_patterns
    assert_names(
      <<~SOLUTION,
        . as [$first, $second] | $first
      SOLUTION
      placeholders: %w[$first $second],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_object_patterns
    assert_names(
      <<~SOLUTION,
        . as {name: $title} | $title
      SOLUTION
      placeholders: %w[$title],
      unchanged: %w[name]
    )
  end
end
