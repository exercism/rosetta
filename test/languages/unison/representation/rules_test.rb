require "test_helper"

class UnisonRepresentationRulesTest < RosettaTest
  track "unison"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      total = (
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      add : Nat -> Nat -> Nat
      add left right = left + right -- the sum
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SAME
  end

  def test_drops_doc_blocks
    assert_same_representation <<~SOLUTION, <<~SAME
      {{ Adds two numbers. }}
      add : Nat -> Nat -> Nat
      add left right = left + right
    SOLUTION
      add : Nat -> Nat -> Nat
      add left right = left + right
    SAME
  end

  def test_drops_everything_after_the_fold
    assert_same_representation <<~SOLUTION, <<~SAME
      limit : Nat
      limit = 1

      ---

      test> check (limit == 1)
    SOLUTION
      limit : Nat
      limit = 1
    SAME
  end

  def test_drops_use
    assert_same_representation <<~SOLUTION, <<~SAME
      use Nat mod

      parity : Nat -> Nat
      parity count = mod count 2
    SOLUTION
      parity : Nat -> Nat
      parity count =
        use Nat mod
        mod count 2
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      limit : Nat
      limit =
        1
    SOLUTION
      limit : Nat
      limit = 1
    SAME
  end

  def test_keeps_delayed_terms_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run : '{IO} ()
      run = 'show
    SOLUTION
      run : '{IO} ()
      run = do show
    DIFFERENT
  end

  def test_keeps_delayed_types_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run : '{IO} ()
      run = 'unit
    SOLUTION
      run : IO ()
      run = 'unit
    DIFFERENT
  end

  def test_keeps_groups_of_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : Nat -> Nat
      total count = double (triple count)
    SOLUTION
      total : Nat -> Nat
      total count = double (triple) count
    DIFFERENT
  end

  def test_keeps_lambda_parameters_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      add : Nat -> Nat -> Nat
      add = left right -> right
    SOLUTION
      add : Nat -> Nat -> Nat
      add = left -> right right
    DIFFERENT
  end

  def test_keeps_statements_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      run : Nat -> ()
      run count =
        show count
        show 1
    SOLUTION
      run : Nat -> ()
      run count =
        show count show 1
    DIFFERENT
  end

  def test_keeps_the_order_of_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      difference : Nat -> Nat -> Nat
      difference left right = left - right
    SOLUTION
      difference : Nat -> Nat -> Nat
      difference left right = right - left
    DIFFERENT
  end

  def test_keeps_type_arguments_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      first : Pair Nat Nat -> Nat
      first pair = 1
    SOLUTION
      first : Pair Nat -> Nat Nat
      first pair = 1
    DIFFERENT
  end
end
