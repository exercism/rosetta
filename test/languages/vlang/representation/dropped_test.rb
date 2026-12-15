require "test_helper"

class VlangRepresentationDroppedTest < RosettaTest
  track "vlang"

  def test_drops_block_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      /* Adds two numbers */
      fn add(left int, right int) int {
      	return /* The sum */ left + right
      }
    SOLUTION
      fn add(left int, right int) int {
      	return left + right
      }
    SAME
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      // Adds two numbers
      fn add(left int, right int) int {
      	return left + right // The sum
      }
    SOLUTION
      fn add(left int, right int) int {
      	return left + right
      }
    SAME
  end

  def test_drops_imports_with_aliases
    assert_same_representation <<~SOLUTION, <<~SAME
      import arrays as items

      fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    SAME
  end

  def test_drops_imports_with_names
    assert_same_representation <<~SOLUTION, <<~SAME
      import math { abs }

      fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import math

      fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    SAME
  end
end
