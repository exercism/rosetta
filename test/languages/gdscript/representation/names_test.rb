require "test_helper"

class GDScriptRepresentationNamesTest < RosettaTest
  track "gdscript"

  def test_renames_functions
    assert_names(
      <<~SOLUTION,
        func greet():
        	return 1
      SOLUTION
      placeholders: %w[greet],
      unchanged: []
    )
  end

  def test_renames_parameters
    assert_names(
      <<~SOLUTION,
        func add(left, right):
        	return left + right
      SOLUTION
      placeholders: %w[add left right],
      unchanged: []
    )
  end

  def test_renames_parameters_with_defaults
    assert_names(
      <<~SOLUTION,
        func greet(name = "you"):
        	return name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: []
    )
  end

  def test_renames_parameters_with_types
    assert_names(
      <<~SOLUTION,
        func greet(name: String):
        	return name
      SOLUTION
      placeholders: %w[greet name],
      unchanged: []
    )
  end

  def test_renames_lambda_parameters
    assert_names(
      <<~SOLUTION,
        var double = func(value): return value * 2
      SOLUTION
      placeholders: %w[double value],
      unchanged: []
    )
  end

  def test_renames_named_lambdas
    assert_names(
      <<~SOLUTION,
        var run = func twice(value): return value * 2
      SOLUTION
      placeholders: %w[run twice value],
      unchanged: []
    )
  end

  def test_renames_variables
    assert_names(
      <<~SOLUTION,
        func total():
        	var count = 0
        	return count
      SOLUTION
      placeholders: %w[total count],
      unchanged: []
    )
  end

  def test_renames_script_variables
    assert_names(
      <<~SOLUTION,
        var score = 0

        func add():
        	score += 1
      SOLUTION
      placeholders: %w[score add],
      unchanged: []
    )
  end

  def test_renames_loop_variables
    assert_names(
      <<~SOLUTION,
        func show(items):
        	for item in items:
        		print(item)
      SOLUTION
      placeholders: %w[show items item],
      unchanged: %w[print]
    )
  end

  def test_renames_constants
    assert_names(
      <<~SOLUTION,
        const LIMIT = 5
        var total = LIMIT
      SOLUTION
      placeholders: %w[LIMIT total],
      unchanged: []
    )
  end

  def test_renames_classes
    assert_names(
      <<~SOLUTION,
        class Counter:
        	var total = 1

        var counter = Counter.new()
      SOLUTION
      placeholders: %w[Counter total counter],
      unchanged: %w[new]
    )
  end

  def test_renames_class_names
    assert_names(
      <<~SOLUTION,
        class_name Counter
      SOLUTION
      placeholders: %w[Counter],
      unchanged: []
    )
  end

  def test_renames_enums
    assert_names(
      <<~SOLUTION,
        enum Color { RED }
      SOLUTION
      placeholders: %w[Color RED],
      unchanged: []
    )
  end

  def test_renames_enum_values
    assert_names(
      <<~SOLUTION,
        enum Color { RED, GREEN }

        var paint = Color.RED
      SOLUTION
      placeholders: %w[Color RED GREEN paint],
      unchanged: []
    )
  end

  def test_renames_enum_values_with_numbers
    assert_names(
      <<~SOLUTION,
        enum Level { LOW = 1, HIGH = 2 }
      SOLUTION
      placeholders: %w[Level LOW HIGH],
      unchanged: []
    )
  end

  def test_renames_signals
    assert_names(
      <<~SOLUTION,
        signal finished

        func done():
        	finished.emit()
      SOLUTION
      placeholders: %w[finished done],
      unchanged: %w[emit]
    )
  end

  def test_renames_signal_parameters
    assert_names(
      <<~SOLUTION,
        signal hit(damage)
      SOLUTION
      placeholders: %w[hit damage],
      unchanged: []
    )
  end

  def test_renames_members_read_through_self
    assert_names(
      <<~SOLUTION,
        var size_x = 1

        func width():
        	return self.size_x
      SOLUTION
      placeholders: %w[size_x width],
      unchanged: %w[self]
    )
  end

  def test_renames_built_in_callbacks
    assert_names(
      <<~SOLUTION,
        func _ready():
        	pass
      SOLUTION
      placeholders: %w[_ready],
      unchanged: []
    )
  end

  def test_renames_library_functions_defined_in_the_solution
    assert_names(
      <<~SOLUTION,
        func size():
        	return 1
      SOLUTION
      placeholders: %w[size],
      unchanged: []
    )
  end

  def test_keeps_library_functions
    assert_names(
      <<~SOLUTION,
        func measure(item):
        	return str(item)
      SOLUTION
      placeholders: %w[measure item],
      unchanged: %w[str]
    )
  end

  def test_keeps_members_of_other_objects
    assert_names(
      <<~SOLUTION,
        func measure(item):
        	return item.size
      SOLUTION
      placeholders: %w[measure item],
      unchanged: %w[size]
    )
  end

  def test_keeps_names_bound_by_match_patterns
    assert_names(
      <<~SOLUTION,
        func check(value):
        	match value:
        		var bound:
        			return bound
      SOLUTION
      placeholders: %w[check value],
      unchanged: %w[bound]
    )
  end

  def test_keeps_the_defaults_of_parameters
    assert_names(
      <<~SOLUTION,
        func scale(factor = PI):
        	return factor
      SOLUTION
      placeholders: %w[scale factor],
      unchanged: %w[PI]
    )
  end
end
