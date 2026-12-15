require "test_helper"

class VlangRepresentationRulesTest < RosettaTest
  track "vlang"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      total := (
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total := (left * right) + extra
    SOLUTION
      total := left * right + extra
    SAME
  end

  def test_ignores_lines_that_start_with_a_dot
    assert_same_representation <<~SOLUTION, <<~SAME
      total := items.filter(it > 0)
      	.len
    SOLUTION
      total := items.filter(it > 0).len
    SAME
  end

  def test_ignores_semicolons_between_statements
    assert_same_representation <<~SOLUTION, <<~SAME
      fn double(count int) int {
      	total := count * 2; return total
      }
    SOLUTION
      fn double(count int) int {
      	total := count * 2
      	return total
      }
    SAME
  end

  def test_ignores_trailing_commas_in_arrays
    assert_same_representation <<~SOLUTION, <<~SAME
      numbers := [1, 2,]
    SOLUTION
      numbers := [1, 2]
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total := add(1, 2,)
    SOLUTION
      total := add(1, 2)
    SAME
  end

  def test_ignores_trailing_commas_in_struct_values
    assert_same_representation <<~SOLUTION, <<~SAME
      point := Point{ x: 1, y: 2, }
    SOLUTION
      point := Point{ x: 1, y: 2 }
    SAME
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total := left * (right + extra)
    SOLUTION
      total := left * right + extra
    DIFFERENT
  end

  def test_keeps_module_main_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      module main

      fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    DIFFERENT
  end

  def test_keeps_mut_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      mut total := 0
    SOLUTION
      total := 0
    DIFFERENT
  end

  def test_keeps_pub_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pub fn double(count int) int {
      	return count * 2
      }
    SOLUTION
      fn double(count int) int {
      	return count * 2
      }
    DIFFERENT
  end

  def test_keeps_the_order_of_functions
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      fn double(count int) int {
      	return count * 2
      }

      fn triple(count int) int {
      	return count * 3
      }
    SOLUTION
      fn triple(count int) int {
      	return count * 3
      }

      fn double(count int) int {
      	return count * 2
      }
    DIFFERENT
  end

  def test_keeps_the_parts_of_a_for_clause_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      for ; count < 9; {
      	break
      }
    SOLUTION
      for ; ; count < 9 {
      	break
      }
    DIFFERENT
  end
end
