require "test_helper"

class CFMLRepresentationExpressionsTest < RosettaTest
  track "cfml"

  def test_ignores_and_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = ready && waiting;
    SOLUTION
      ok = ready AND waiting;
    SAME
  end

  def test_ignores_brackets_around_a_return_value
    assert_same_representation <<~SOLUTION, <<~SAME
      function double(number) {
          return number * 2;
      }
    SOLUTION
      function double(number) {
          return (number * 2);
      }
    SAME
  end

  def test_ignores_brackets_around_an_arrow_parameter
    assert_same_representation <<~SOLUTION, <<~SAME
      doubled = items.map(item => item * 2);
    SOLUTION
      doubled = items.map((item) => item * 2);
    SAME
  end

  def test_ignores_brackets_that_only_group
    assert_same_representation <<~SOLUTION, <<~SAME
      total = price * count + tax;
    SOLUTION
      total = (price * count) + tax;
    SAME
  end

  def test_ignores_ct_for_contains
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left contains right;
    SOLUTION
      ok = left CT right;
    SAME
  end

  def test_ignores_diamond_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left != right;
    SOLUTION
      ok = left <> right;
    SAME
  end

  def test_ignores_eq_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left == right;
    SOLUTION
      ok = left EQ right;
    SAME
  end

  def test_ignores_equal_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left == right;
    SOLUTION
      ok = left EQUAL right;
    SAME
  end

  def test_ignores_gt_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left > right;
    SOLUTION
      ok = left GT right;
    SAME
  end

  def test_ignores_gte_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left >= right;
    SOLUTION
      ok = left GTE right;
    SAME
  end

  def test_ignores_is_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left == right;
    SOLUTION
      ok = left IS right;
    SAME
  end

  def test_ignores_is_not_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left != right;
    SOLUTION
      ok = left IS NOT right;
    SAME
  end

  def test_ignores_less_than_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left < right;
    SOLUTION
      ok = left LESS THAN right;
    SAME
  end

  def test_ignores_lt_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left < right;
    SOLUTION
      ok = left LT right;
    SAME
  end

  def test_ignores_lte_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left <= right;
    SOLUTION
      ok = left LTE right;
    SAME
  end

  def test_ignores_mod_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      rest = count % 4;
    SOLUTION
      rest = count MOD 4;
    SAME
  end

  def test_ignores_neq_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = left != right;
    SOLUTION
      ok = left NEQ right;
    SAME
  end

  def test_ignores_not_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = !ready;
    SOLUTION
      ok = NOT ready;
    SAME
  end

  def test_ignores_or_for_symbol
    assert_same_representation <<~SOLUTION, <<~SAME
      ok = ready || waiting;
    SOLUTION
      ok = ready OR waiting;
    SAME
  end

  def test_keeps_arrow_apart_from_lambda
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      doubled = items.map((item) => item * 2);
    SOLUTION
      doubled = items.map((item) -> item * 2);
    DIFFERENT
  end

  def test_keeps_brackets_in_subtraction
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left - (middle - right);
    SOLUTION
      total = left - middle - right;
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = (price + tax) * count;
    SOLUTION
      total = price + tax * count;
    DIFFERENT
  end

  def test_keeps_contains_apart_from_equality
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ok = left contains right;
    SOLUTION
      ok = left == right;
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left + right;
    SOLUTION
      total = left - right;
    DIFFERENT
  end

  def test_keeps_strict_equality_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      ok = left === right;
    SOLUTION
      ok = left == right;
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = left - right;
    SOLUTION
      total = right - left;
    DIFFERENT
  end
end
