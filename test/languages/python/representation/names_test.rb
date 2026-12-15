require "test_helper"

class PythonRepresentationNamesTest < RosettaTest
  track "python"

  def test_ignores_names
    assert_same_representation <<~SOLUTION, <<~SAME
      class Box:
          def area(self, width, height=1):
              total = width * height
              return total
    SOLUTION
      class Crate:
          def size(this, length, depth=1):
              result = length * depth
              return result
    SAME
  end

  def test_names_functions
    assert_names(
      <<~SOLUTION,
        def hello():
            return "hi"
      SOLUTION
      placeholders: %w[hello],
      unchanged: %w[]
    )
  end

  def test_names_classes
    assert_names(
      <<~SOLUTION,
        class Counter:
            pass
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[]
    )
  end

  def test_names_parameters
    assert_names(
      <<~SOLUTION,
        def area(width, height):
            return width * height
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[]
    )
  end

  def test_names_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        def greet(name="you"):
            return name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: %w[]
    )
  end

  def test_names_splat_parameters
    assert_names(
      <<~SOLUTION,
        def total(*numbers, **options):
            return numbers, options
      SOLUTION
      placeholders: %w[total numbers options],
      unchanged: %w[]
    )
  end

  def test_names_self
    assert_names(
      <<~SOLUTION,
        class Box:
            def get(self):
                return self
      SOLUTION
      placeholders: %w[Box get self],
      unchanged: %w[]
    )
  end

  def test_names_lambda_parameters
    assert_names(
      <<~SOLUTION,
        lambda count, step=1: count * step
      SOLUTION
      placeholders: %w[count step],
      unchanged: %w[]
    )
  end

  def test_names_assigned_variables
    assert_names(
      <<~SOLUTION,
        total = price * 2
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[price]
    )
  end

  def test_names_augmented_assignments
    assert_names(
      <<~SOLUTION,
        total += 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_names_annotated_assignments
    assert_names(
      <<~SOLUTION,
        total: int = 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_names_tuple_unpacking
    assert_names(
      <<~SOLUTION,
        first, second = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end

  def test_names_list_unpacking
    assert_names(
      <<~SOLUTION,
        [first, second] = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end

  def test_names_star_unpacking
    assert_names(
      <<~SOLUTION,
        first, *rest = items
      SOLUTION
      placeholders: %w[first rest],
      unchanged: %w[items]
    )
  end

  def test_names_nested_unpacking
    assert_names(
      <<~SOLUTION,
        first, (second, *rest) = items
      SOLUTION
      placeholders: %w[first second rest],
      unchanged: %w[items]
    )
  end

  def test_names_global_variables
    assert_names(
      <<~SOLUTION,
        def read():
            global count
            return count
      SOLUTION
      placeholders: %w[read count],
      unchanged: %w[]
    )
  end

  def test_names_walrus_names
    assert_names(
      <<~SOLUTION,
        if (found := find(items)):
            pass
      SOLUTION
      placeholders: %w[found],
      unchanged: %w[find items]
    )
  end

  def test_names_loop_variables
    assert_names(
      <<~SOLUTION,
        for item in items:
            pass
      SOLUTION
      placeholders: %w[item],
      unchanged: %w[items]
    )
  end

  def test_names_tuple_variables_in_loops
    assert_names(
      <<~SOLUTION,
        for key, value in pairs:
            pass
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[pairs]
    )
  end

  def test_names_comprehension_variables
    assert_names(
      <<~SOLUTION,
        doubled = [item * 2 for item in items]
      SOLUTION
      placeholders: %w[doubled item],
      unchanged: %w[items]
    )
  end

  def test_names_with_targets
    assert_names(
      <<~SOLUTION,
        with open(path) as handle:
            pass
      SOLUTION
      placeholders: %w[handle],
      unchanged: %w[open path]
    )
  end

  def test_names_exception_variables
    assert_names(
      <<~SOLUTION,
        try:
            run()
        except ValueError as error:
            pass
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run ValueError]
    )
  end

  def test_names_assigned_attributes
    assert_names(
      <<~SOLUTION,
        box.width = 1
      SOLUTION
      placeholders: %w[width],
      unchanged: %w[box]
    )
  end

  def test_names_attributes_in_augmented_assignments
    assert_names(
      <<~SOLUTION,
        box.width += 1
      SOLUTION
      placeholders: %w[width],
      unchanged: %w[box]
    )
  end

  def test_names_attributes_in_tuple_unpacking
    assert_names(
      <<~SOLUTION,
        box.width, box.height = 1, 2
      SOLUTION
      placeholders: %w[width height],
      unchanged: %w[box]
    )
  end

  def test_names_attributes_in_loops
    assert_names(
      <<~SOLUTION,
        for box.width in widths:
            pass
      SOLUTION
      placeholders: %w[width],
      unchanged: %w[box widths]
    )
  end

  def test_names_keyword_arguments
    assert_names(
      <<~SOLUTION,
        sorted(words, key=len)
      SOLUTION
      placeholders: %w[key],
      unchanged: %w[sorted words len]
    )
  end

  def test_names_every_use_of_a_name_after_a_dot
    assert_names(
      <<~SOLUTION,
        def count(items):
            return items.count(1)
      SOLUTION
      placeholders: %w[count items],
      unchanged: %w[]
    )
  end

  def test_names_variables_named_like_built_ins
    assert_names(
      <<~SOLUTION,
        sum = 0
        sum += 1
      SOLUTION
      placeholders: %w[sum],
      unchanged: %w[]
    )
  end

  def test_names_built_in_names_that_are_parameters
    assert_names(
      <<~SOLUTION,
        def double(list):
            return list * 2
      SOLUTION
      placeholders: %w[double list],
      unchanged: %w[]
    )
  end

  def test_names_functions_named_like_built_ins
    assert_names(
      <<~SOLUTION,
        def exit():
            pass
      SOLUTION
      placeholders: %w[exit],
      unchanged: %w[]
    )
  end

  def test_keeps_names_that_are_never_defined
    assert_names(
      <<~SOLUTION,
        size = len(items)
      SOLUTION
      placeholders: %w[size],
      unchanged: %w[len items]
    )
  end

  def test_keeps_attributes_that_are_only_read
    assert_names(
      <<~SOLUTION,
        size = box.width
      SOLUTION
      placeholders: %w[size],
      unchanged: %w[box width]
    )
  end

  def test_keeps_names_that_case_patterns_capture
    assert_names(
      <<~SOLUTION,
        match command:
            case [first, *rest]:
                pass
      SOLUTION
      placeholders: %w[],
      unchanged: %w[command first rest]
    )
  end

  def test_keeps_import_alias_names
    assert_names(
      <<~SOLUTION,
        import numpy as np
        total = np.sum(values)
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[np sum values]
    )
  end
end
