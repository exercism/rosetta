require "test_helper"

class SMLRepresentationPrecedenceTest < RosettaTest
  track "sml"

  def test_groups_by_infix_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      infix 7 |>
      val total = left + (right |> count)
    SOLUTION
      infix 7 |>
      val total = left + right |> count
    SAME
  end

  def test_groups_by_infixr_declarations
    assert_same_representation <<~SOLUTION, <<~SAME
      infixr 5 ++
      val total = left ++ (right ++ count)
    SOLUTION
      infixr 5 ++
      val total = left ++ right ++ count
    SAME
  end

  def test_groups_calls_tighter_than_operators
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = (double left) + (double right)
    SOLUTION
      val total = double left + double right
    SAME
  end

  def test_groups_comparison_below_andalso
    assert_same_representation <<~SOLUTION, <<~SAME
      val ok = (left = right) andalso valid
    SOLUTION
      val ok = left = right andalso valid
    SAME
  end

  def test_groups_cons_from_the_right
    assert_same_representation <<~SOLUTION, <<~SAME
      val items = first :: (second :: rest)
    SOLUTION
      val items = first :: second :: rest
    SAME
  end

  def test_groups_cons_in_patterns
    assert_same_representation <<~SOLUTION, <<~SAME
      fun second (first :: (second :: rest)) = second
    SOLUTION
      fun second (first :: second :: rest) = second
    SAME
  end

  def test_groups_operators_by_precedence
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = left + (right * count)
    SOLUTION
      val total = left + right * count
    SAME
  end

  def test_ignores_brackets_that_match_precedence
    assert_same_representation <<~SOLUTION, <<~SAME
      val total = (left * right) + count
    SOLUTION
      val total = left * right + count
    SAME
  end

  def test_keeps_cons_apart_from_grouping_left
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val items = first :: second :: rest
    SOLUTION
      val items = (first :: second) :: rest
    DIFFERENT
  end

  def test_keeps_infix_precedences_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      infix 7 |>
      val total = left + right |> count
    SOLUTION
      infix 1 |>
      val total = left + right |> count
    DIFFERENT
  end

  def test_keeps_nested_calls_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = add (double count)
    SOLUTION
      val total = add double count
    DIFFERENT
  end

  def test_keeps_op_calls_apart_from_infix
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      val total = op + (left, right)
    SOLUTION
      val total = left + right
    DIFFERENT
  end

  def test_treats_nonfix_as_a_call
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      nonfix +
      val total = left + right
    SOLUTION
      val total = left + right
    DIFFERENT
  end
end
