require "test_helper"

class MoonscriptRepresentationNamesTest < RosettaTest
  track "moonscript"

  def test_keeps_constructor_name
    assert_names(
      <<~SOLUTION,
        class Counter
          new: => 1
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[new]
    )
  end

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        joined = table.concat items
      SOLUTION
      placeholders: %w[joined],
      unchanged: %w[table concat]
    )
  end

  def test_keeps_metamethod_names
    assert_names(
      <<~SOLUTION,
        point = {__eq: equals}
      SOLUTION
      placeholders: %w[point],
      unchanged: %w[__eq]
    )
  end

  def test_keeps_method_names
    assert_names(
      <<~'SOLUTION',
        joined = text\upper!
      SOLUTION
      placeholders: %w[joined],
      unchanged: %w[upper]
    )
  end

  def test_renames_class_fields
    assert_names(
      <<~SOLUTION,
        class Counter
          @made: 0
      SOLUTION
      placeholders: %w[Counter made],
      unchanged: %w[]
    )
  end

  def test_renames_class_properties
    assert_names(
      <<~SOLUTION,
        class Counter
          area: => 1
      SOLUTION
      placeholders: %w[Counter area],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter
          new: => Counter!
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[new]
    )
  end

  def test_renames_comprehension_variables
    assert_names(
      <<~SOLUTION,
        doubled = [count * 2 for count in *items]
      SOLUTION
      placeholders: %w[doubled count],
      unchanged: %w[]
    )
  end

  def test_renames_counting_loop_variables
    assert_names(
      <<~SOLUTION,
        for index = 1, 10
          print index
      SOLUTION
      placeholders: %w[index],
      unchanged: %w[]
    )
  end

  def test_renames_fields_set_by_parameters
    assert_names(
      <<~SOLUTION,
        class Counter
          new: (@count) =>
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[]
    )
  end

  def test_renames_fields_set_in_with
    assert_names(
      <<~SOLUTION,
        with settings
          .count = 0
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_fields_set_on_tables
    assert_names(
      <<~SOLUTION,
        M = {}
        M.go = -> 1
      SOLUTION
      placeholders: %w[M go],
      unchanged: %w[]
    )
  end

  def test_renames_keys_called_new_outside_classes
    assert_names(
      <<~SOLUTION,
        point = {new: 1}
      SOLUTION
      placeholders: %w[point new],
      unchanged: %w[]
    )
  end

  def test_renames_local_variables
    assert_names(
      <<~SOLUTION,
        local total
        total = 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_loop_patterns
    assert_names(
      <<~SOLUTION,
        for {row, column} in *points
          print row, column
      SOLUTION
      placeholders: %w[row column],
      unchanged: %w[]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for key, value in pairs items
          print key, value
      SOLUTION
      placeholders: %w[key value],
      unchanged: %w[]
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        area = (width, height = 1) -> width * height
      SOLUTION
      placeholders: %w[area width height],
      unchanged: %w[]
    )
  end

  def test_renames_renamed_pattern_values
    assert_names(
      <<~SOLUTION,
        {count: total} = totals
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end

  def test_renames_self_fields
    assert_names(
      <<~SOLUTION,
        class Counter
          add: =>
            @count = 1
      SOLUTION
      placeholders: %w[Counter add count],
      unchanged: %w[]
    )
  end

  def test_renames_shorthand_table_keys
    assert_names(
      <<~SOLUTION,
        count = 1
        point = {:count}
      SOLUTION
      placeholders: %w[count point],
      unchanged: %w[]
    )
  end

  def test_renames_shorthand_table_patterns
    assert_names(
      <<~SOLUTION,
        {:count} = totals
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[]
    )
  end

  def test_renames_table_keys
    assert_names(
      <<~SOLUTION,
        point = {row: 1}
      SOLUTION
      placeholders: %w[point row],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_table_patterns
    assert_names(
      <<~SOLUTION,
        {first, second} = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[]
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        total = 1
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[]
    )
  end
end
