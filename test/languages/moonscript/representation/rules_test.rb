require "test_helper"

class MoonscriptRepresentationRulesTest < RosettaTest
  track "moonscript"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      total = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      -- Adds
      total = 1 -- trailing
    SOLUTION
      total = 1
    SAME
  end

  def test_drops_import_from
    assert_same_representation <<~SOLUTION, <<~SAME
      import fold from require 'moon'
      total = 1
    SOLUTION
      total = 1
    SAME
  end

  def test_drops_local_requires
    assert_same_representation <<~SOLUTION, <<~SAME
      local List = require 'pl.List'
      total = 1
    SOLUTION
      total = 1
    SAME
  end

  def test_drops_required_modules
    assert_same_representation <<~SOLUTION, <<~SAME
      List = require 'pl.List'
      total = 1
    SOLUTION
      total = 1
    SAME
  end

  def test_keeps_comparisons_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      same = left != right
    SOLUTION
      same = left == right
    DIFFERENT
  end

  def test_keeps_dots_apart_from_backslashes
    refute_same_representation <<~SOLUTION, <<~'DIFFERENT'
      total = counter.next!
    SOLUTION
      total = counter\next!
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left + right
    SOLUTION
      total = left - right
    DIFFERENT
  end

  def test_keeps_requires_that_are_not_assignments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      require 'setup'
      total = 1
    SOLUTION
      total = 1
    DIFFERENT
  end

  def test_keeps_slice_bounds_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      tail = items[2,]
    SOLUTION
      tail = items[,2]
    DIFFERENT
  end

  def test_keeps_slices_apart_from_indexes
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      tail = items[2]
    SOLUTION
      tail = items[2,]
    DIFFERENT
  end

  def test_keeps_thin_and_fat_arrows_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      show = -> 1
    SOLUTION
      show = => 1
    DIFFERENT
  end

  def test_keeps_unary_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = -items
    SOLUTION
      total = #items
    DIFFERENT
  end

  def test_keeps_update_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total += 1
    SOLUTION
      total -= 1
    DIFFERENT
  end
end
