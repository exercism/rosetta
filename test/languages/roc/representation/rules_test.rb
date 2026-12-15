require "test_helper"

class RocRepresentationRulesTest < RosettaTest
  track "roc"

  def test_code_that_does_not_parse
    assert_parse_error <<~SOLUTION
      total = |count| (count +
    SOLUTION
  end

  def test_drops_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      # Adds one
      increment = |count| count + 1
    SOLUTION
      increment = |count| count + 1
    SAME
  end

  def test_drops_doc_comments
    assert_same_representation <<~SOLUTION, <<~SAME
      ## Adds one
      increment = |count| count + 1
    SOLUTION
      increment = |count| count + 1
    SAME
  end

  def test_drops_imports
    assert_same_representation <<~SOLUTION, <<~SAME
      import Helpers exposing [shout]

      greet = |name| name
    SOLUTION
      greet = |name| name
    SAME
  end

  def test_ignores_layout
    assert_same_representation <<~SOLUTION, <<~SAME
      add = |left, right|
          left + right
    SOLUTION
      add   = |left,right| left+right
    SAME
  end

  def test_ignores_trailing_commas_in_calls
    assert_same_representation <<~SOLUTION, <<~SAME
      total = add(count, 1,)
    SOLUTION
      total = add(count, 1)
    SAME
  end

  def test_ignores_trailing_commas_in_lists
    assert_same_representation <<~SOLUTION, <<~SAME
      items = [1, 2,]
    SOLUTION
      items = [1, 2]
    SAME
  end

  def test_keeps_and_apart_from_or
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      both = |left, right| left and right
    SOLUTION
      both = |left, right| left or right
    DIFFERENT
  end

  def test_keeps_arrows_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      double : U64 -> U64
    SOLUTION
      double : U64 => U64
    DIFFERENT
  end

  def test_keeps_opaque_types_apart_from_nominal_types
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      Point := { hours : U8 }
    SOLUTION
      Point :: { hours : U8 }
    DIFFERENT
  end

  def test_keeps_operators_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      next = |count| count + 1
    SOLUTION
      next = |count| count - 1
    DIFFERENT
  end

  def test_keeps_the_try_operator
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total = parse(text)?
    SOLUTION
      total = parse(text)
    DIFFERENT
  end
end
