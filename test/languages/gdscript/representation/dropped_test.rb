require "test_helper"

class GDScriptRepresentationDroppedTest < RosettaTest
  track "gdscript"

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds one
      func add(count):
      	return count + 1 # The sum
    SOLUTION
      func add(count):
      	return count + 1
    SAME
  end

  def test_drops_constant_types
    assert_same_representation <<~SOLUTION, <<~SAME
      const LIMIT: int = 5
    SOLUTION
      const LIMIT = 5
    SAME
  end

  def test_drops_docstrings_at_the_top
    assert_same_representation <<~SOLUTION, <<~SAME
      """Maths helpers."""

      func add(count):
      	return count + 1
    SOLUTION
      func add(count):
      	return count + 1
    SAME
  end

  def test_drops_docstrings
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(count):
      	"""Adds one."""
      	return count + 1
    SOLUTION
      func add(count):
      	return count + 1
    SAME
  end

  def test_drops_generic_types
    assert_same_representation <<~SOLUTION, <<~SAME
      var items: Array[int] = []
    SOLUTION
      var items = []
    SAME
  end

  def test_drops_lambda_types
    assert_same_representation <<~SOLUTION, <<~SAME
      var double = func(value: int) -> int: return value * 2
    SOLUTION
      var double = func(value): return value * 2
    SAME
  end

  def test_drops_loop_variable_types
    assert_same_representation <<~SOLUTION, <<~SAME
      func show(items):
      	for item: int in items:
      		print(item)
    SOLUTION
      func show(items):
      	for item in items:
      		print(item)
    SAME
  end

  def test_drops_parameter_types_with_defaults
    assert_same_representation <<~SOLUTION, <<~SAME
      func scale(factor: int = 2):
      	return factor
    SOLUTION
      func scale(factor = 2):
      	return factor
    SAME
  end

  def test_drops_parameter_types
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(left: int, right: int):
      	return left + right
    SOLUTION
      func add(left, right):
      	return left + right
    SAME
  end

  def test_drops_region_markers
    assert_same_representation <<~SOLUTION, <<~SAME
      #region Maths
      func add(count):
      	return count + 1
      #endregion
    SOLUTION
      func add(count):
      	return count + 1
    SAME
  end

  def test_drops_return_types
    assert_same_representation <<~SOLUTION, <<~SAME
      func count() -> int:
      	return 1
    SOLUTION
      func count():
      	return 1
    SAME
  end

  def test_drops_strings_that_stand_alone
    assert_same_representation <<~SOLUTION, <<~SAME
      func add(count):
      	'Adds one.'
      	return count + 1
    SOLUTION
      func add(count):
      	return count + 1
    SAME
  end

  def test_drops_variable_types
    assert_same_representation <<~SOLUTION, <<~SAME
      func total():
      	var count: int = 1
      	return count
    SOLUTION
      func total():
      	var count = 1
      	return count
    SAME
  end
end
