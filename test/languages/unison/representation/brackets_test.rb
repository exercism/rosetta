require "test_helper"

class UnisonRepresentationBracketsTest < RosettaTest
  track "unison"

  def test_ignores_brackets_around_guards
    assert_same_representation <<~SOLUTION, <<~SAME
      sign : Int -> Nat
      sign = cases
        count
          | (count > +0) -> 1
          | otherwise -> 0
    SOLUTION
      sign : Int -> Nat
      sign = cases
        count
          | count > +0 -> 1
          | otherwise -> 0
    SAME
  end

  def test_ignores_brackets_around_one_part
    assert_same_representation <<~SOLUTION, <<~SAME
      twice : Nat -> Nat -> Nat
      twice left right = add (left) right
    SOLUTION
      twice : Nat -> Nat -> Nat
      twice left right = add left right
    SAME
  end

  def test_ignores_brackets_around_operators_twice
    assert_same_representation <<~SOLUTION, <<~SAME
      total : [Nat] -> Nat
      total items = List.foldLeft ((+)) 0 items
    SOLUTION
      total : [Nat] -> Nat
      total items = List.foldLeft (+) 0 items
    SAME
  end

  def test_ignores_brackets_around_patterns
    assert_same_representation <<~SOLUTION, <<~SAME
      first : Optional Nat -> Nat
      first = cases
        (Some value) -> value
        None -> 0
    SOLUTION
      first : Optional Nat -> Nat
      first = cases
        Some value -> value
        None -> 0
    SAME
  end

  def test_ignores_brackets_around_tuples
    assert_same_representation <<~SOLUTION, <<~SAME
      pair : Nat -> (Nat, Nat)
      pair count = ((count, 1))
    SOLUTION
      pair : Nat -> (Nat, Nat)
      pair count = (count, 1)
    SAME
  end

  def test_ignores_brackets_around_types
    assert_same_representation <<~SOLUTION, <<~SAME
      double : (Nat) -> Nat
      double count = count * 2
    SOLUTION
      double : Nat -> Nat
      double count = count * 2
    SAME
  end

  def test_ignores_brackets_around_whole_expressions
    assert_same_representation <<~SOLUTION, <<~SAME
      sum : Nat -> Nat -> Nat
      sum left right = (left + right)
    SOLUTION
      sum : Nat -> Nat -> Nat
      sum left right = left + right
    SAME
  end

  def test_ignores_repeated_brackets
    assert_same_representation <<~SOLUTION, <<~SAME
      total : Nat -> Nat
      total count = double ((triple count))
    SOLUTION
      total : Nat -> Nat
      total count = double (triple count)
    SAME
  end

  def test_keeps_brackets_around_arguments
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : Nat -> Nat
      total count = double (triple count) 1
    SOLUTION
      total : Nat -> Nat
      total count = double triple count 1
    DIFFERENT
  end

  def test_keeps_brackets_around_ifs
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      choose : Boolean -> Nat -> Nat
      choose flag count = double (if flag then 1 else 2) count
    SOLUTION
      choose : Boolean -> Nat -> Nat
      choose flag count = double if flag then 1 else 2 count
    DIFFERENT
  end

  def test_keeps_brackets_around_lambdas
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : [Nat] -> [Nat]
      total items = List.map (item -> item + 1) items
    SOLUTION
      total : [Nat] -> [Nat]
      total items = List.map item -> item + 1 items
    DIFFERENT
  end

  def test_keeps_brackets_around_operands
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : Nat -> Nat -> Nat
      total left right = double (left + right)
    SOLUTION
      total : Nat -> Nat -> Nat
      total left right = double left + right
    DIFFERENT
  end

  def test_keeps_brackets_on_the_right_of_operators
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      difference : Nat -> Nat -> Nat -> Nat
      difference left right count = left - (right - count)
    SOLUTION
      difference : Nat -> Nat -> Nat -> Nat
      difference left right count = left - right - count
    DIFFERENT
  end

  def test_keeps_brackets_that_change_the_order
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : Nat -> Nat -> Nat -> Nat
      total left right count = (left + right) * count
    SOLUTION
      total : Nat -> Nat -> Nat -> Nat
      total left right count = left + right * count
    DIFFERENT
  end

  def test_keeps_function_types_in_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      apply : (Nat -> Nat) -> Nat
      apply function = function 1
    SOLUTION
      apply : Nat -> Nat -> Nat
      apply function = function 1
    DIFFERENT
  end

  def test_keeps_namespaced_operators_in_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : [Nat] -> [Nat]
      total items = List.map (Nat.+) items
    SOLUTION
      total : [Nat] -> [Nat]
      total items = List.map Nat.+ items
    DIFFERENT
  end

  def test_keeps_operators_in_brackets_apart
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      total : [Nat] -> Nat
      total items = List.foldLeft (+) 0 items
    SOLUTION
      total : [Nat] -> Nat
      total items = List.foldLeft + 0 items
    DIFFERENT
  end

  def test_keeps_tuples_apart_from_brackets
    refute_same_representation <<~SOLUTION, <<~DIFFERENT
      pair : Nat -> (Nat, Nat)
      pair count = (count, 1)
    SOLUTION
      pair : Nat -> (Nat, Nat)
      pair count = (count 1)
    DIFFERENT
  end
end
