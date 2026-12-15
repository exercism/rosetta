require "test_helper"

class CoffeescriptRepresentationNamesTest < RosettaTest
  track "coffeescript"

  def test_renames_class_members
    assert_names(
      <<~SOLUTION,
        class Counter
          area: -> 1
      SOLUTION
      placeholders: %w[Counter area],
      unchanged: %w[]
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter
          next: new Counter
      SOLUTION
      placeholders: %w[Counter next],
      unchanged: %w[]
    )
  end

  def test_renames_exception_variables
    assert_names(
      <<~SOLUTION,
        try
          run()
        catch error
          print error
      SOLUTION
      placeholders: %w[error],
      unchanged: %w[run print]
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        for item, index in items
          print item, index
      SOLUTION
      placeholders: %w[item index],
      unchanged: %w[items print]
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

  def test_renames_patterns_in_parameters
    assert_names(
      <<~SOLUTION,
        area = ({width}) -> width
      SOLUTION
      placeholders: %w[area width],
      unchanged: %w[]
    )
  end

  def test_renames_properties_set_by_parameters
    assert_names(
      <<~SOLUTION,
        class Counter
          constructor: (@count) ->
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[]
    )
  end

  def test_renames_properties_set_on_this
    assert_names(
      <<~SOLUTION,
        class Counter
          constructor: ->
            @count = 0
      SOLUTION
      placeholders: %w[Counter count],
      unchanged: %w[]
    )
  end

  def test_renames_prototype_properties
    assert_names(
      <<~SOLUTION,
        Array::sum = -> 1
      SOLUTION
      placeholders: %w[sum],
      unchanged: %w[Array]
    )
  end

  def test_renames_renamed_pattern_values
    assert_names(
      <<~SOLUTION,
        {count: total} = totals
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[count totals]
    )
  end

  def test_renames_rest_patterns
    assert_names(
      <<~SOLUTION,
        [first, rest...] = items
      SOLUTION
      placeholders: %w[first rest],
      unchanged: %w[items]
    )
  end

  def test_renames_static_class_members
    assert_names(
      <<~SOLUTION,
        class Counter
          @create: -> 1
      SOLUTION
      placeholders: %w[Counter create],
      unchanged: %w[]
    )
  end

  def test_renames_variables_in_array_patterns
    assert_names(
      <<~SOLUTION,
        [first, second] = pair
      SOLUTION
      placeholders: %w[first second],
      unchanged: %w[pair]
    )
  end

  def test_renames_variables_in_object_patterns
    assert_names(
      <<~SOLUTION,
        {count} = totals
      SOLUTION
      placeholders: %w[count],
      unchanged: %w[totals]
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

  def test_keeps_library_names
    assert_names(
      <<~SOLUTION,
        total = Math.max items...
        console.log total
      SOLUTION
      placeholders: %w[total],
      unchanged: %w[Math max console log items]
    )
  end

  def test_keeps_constructor_name
    assert_names(
      <<~SOLUTION,
        class Counter
          constructor: -> 1
      SOLUTION
      placeholders: %w[Counter],
      unchanged: %w[constructor]
    )
  end

  def test_keeps_the_keys_of_objects
    assert_names(
      <<~SOLUTION,
        point = {row: 1}
      SOLUTION
      placeholders: %w[point],
      unchanged: %w[row]
    )
  end
end
