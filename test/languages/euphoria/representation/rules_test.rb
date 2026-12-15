require "test_helper"

class EuphoriaRepresentationRulesTest < RosettaTest
  track "euphoria"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      integer total = (
    SOLUTION
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      integer total = (left + right) + extra
    SOLUTION
      integer total = left + right + extra
    SAME
  end

  def test_ignores_dollar_after_constants
    assert_same_representation <<~SOLUTION, <<~SAME
      constant ONE = 1, TWO = 2, $
    SOLUTION
      constant ONE = 1, TWO = 2
    SAME
  end

  def test_ignores_dollar_after_enum_members
    assert_same_representation <<~SOLUTION, <<~SAME
      enum RED, GREEN, $
    SOLUTION
      enum RED, GREEN
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      function one()
          return 1
      end function
    SOLUTION
      function one() return 1 end function
    SAME
  end

  def test_ignores_space_in_empty_arguments
    assert_same_representation <<~SOLUTION, <<~SAME
      integer total = add()
    SOLUTION
      integer total = add( )
    SAME
  end

  def test_ignores_trailing_commas_in_sequences
    assert_same_representation <<~SOLUTION, <<~SAME
      sequence items = {1, 2,}
    SOLUTION
      sequence items = {1, 2}
    SAME
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = left - (right - extra)
    SOLUTION
      integer total = left - right - extra
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = (left + right) * extra
    SOLUTION
      integer total = left + right * extra
    DIFFERENT
  end

  def test_keeps_case_else_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      switch count do
          case else
      end switch
    SOLUTION
      switch count do
          case 1 then
      end switch
    DIFFERENT
  end

  def test_keeps_compound_assignments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      count += 1
    SOLUTION
      count = 1
    DIFFERENT
  end

  def test_keeps_dollar_in_slices
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      sequence rest = items[2..$]
    SOLUTION
      sequence rest = items[2..2]
    DIFFERENT
  end

  def test_keeps_entry_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      while running with entry do
          entry
      end while
    SOLUTION
      while running do
          entry
      end while
    DIFFERENT
  end

  def test_keeps_equals_apart_from_not_equals
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      if left = right then
      end if
    SOLUTION
      if left != right then
      end if
    DIFFERENT
  end

  def test_keeps_fallthru_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      switch count with fallthru do
          case 1 then
      end switch
    SOLUTION
      switch count do
          case 1 then
      end switch
    DIFFERENT
  end

  def test_keeps_left_out_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = add(left,, right)
    SOLUTION
      integer total = add(left, right)
    DIFFERENT
  end

  def test_keeps_left_out_first_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = add(, right)
    SOLUTION
      integer total = add(right)
    DIFFERENT
  end

  def test_keeps_left_out_last_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = add(left,)
    SOLUTION
      integer total = add(left)
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = left + 1
    SOLUTION
      integer total = left - 1
    DIFFERENT
  end

  def test_keeps_public_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      public function one()
          return 1
      end function
    SOLUTION
      function one()
          return 1
      end function
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = left - right
    SOLUTION
      integer total = right - left
    DIFFERENT
  end

  def test_keeps_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      integer total = 1
    SOLUTION
      atom total = 1
    DIFFERENT
  end
end
